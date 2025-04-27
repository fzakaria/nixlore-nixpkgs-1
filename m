From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add <flake>.lib.nixpkgs.configure
Date: Sun, 27 Apr 2025 13:57:34 +0000
Message-ID: <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
In-Reply-To: <402298@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298/commits/3930c9f69e786f2a06d8557448c62b37f74d515e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A clean entrypoint into Nixpkgs not too burdened by 20 years of history.
---
 flake.nix            | 13 +++++++++-
 pkgs/abs/default.nix | 57 ++++++++++++++++++++++++++++++++++++++++++++
 pkgs/abs/tests.nix   | 30 +++++++++++++++++++++++
 3 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/abs/default.nix
 create mode 100644 pkgs/abs/tests.nix

diff --git a/flake.nix b/flake.nix
index 3bd0a48a5cce..aed59e42099e 100644
--- a/flake.nix
+++ b/flake.nix
@@ -94,7 +94,18 @@
               // builtins.removeAttrs args [ "modules" ]
             );
         }
-      );
+      ) // {
+        /**
+          This is the Nixpkgs entrypoint library, also known as `nixpkgs.lib.nixpkgs`.
+          Historically, the Nixpkgs package set has only been handled by means of `pkgs`, the conventional name for the return value of the function that produces a configured package set.
+          However, not everything that is specific to Nixpkgs is _relative_ to the _configured_ package set.
+
+          This library is specifically for un-configured things such as the `configure` function, which is used to produce the configured package set.
+          Other functions and values that relate to packages without referring to instantiated packages can be added here too.
+        */
+        # `nixpkgs` isn't part of the standard library `lib`, so it is intentionally not part of `lib.extend`.
+        nixpkgs = import ./pkgs/abs/default.nix;
+      };
 
       checks = forAllSystems (
         system:
diff --git a/pkgs/abs/default.nix b/pkgs/abs/default.nix
new file mode 100644
index 000000000000..79a7aa59a012
--- /dev/null
+++ b/pkgs/abs/default.nix
@@ -0,0 +1,57 @@
+let
+  lib = import ../../lib;
+  inherit (lib)
+    isString
+    removeAttrs
+    ;
+in
+{
+  /**
+    Configure the Nixpkgs package set.
+
+    By filling in parameters such as the platform, we obtain a constellation of
+    concrete, configured packages, as well as a set of functions that use the
+    configured package set.
+
+    # Inputs
+
+    - `hostPlatform`: The platform on which the built packages can run.
+    - `buildPlatform`: The platform that is used for building the packages.
+    - `overlays`: A list of overlays to apply to the package set.
+    - `crossOverlays`: A list of overlays to apply to the target packages only.
+    - ...: Other attributes should be among the [Nixpkgs configuration options](https://nixos.org/manual/nixpkgs/stable/#sec-config-options-reference).
+
+    # Outputs
+
+    The output is the package set commonly referred to as `pkgs`.
+    Besides many packages, notable attributes include:
+
+    - `_type`: A runtime type tag with value `"pkgs"`
+    - `lib`: The standard library
+    - `stdenv`: The standard build environment
+    - `testers`: Functions that produce derivations that fail to build if something is wrong.
+  */
+  # TODO: review copied `crossOverlays` doc: isn't it supposed to be "host packages only"? We don't even have "target" in this context.
+  configure = parameters@{ hostPlatform, ... }:
+    # For now, we convert the parameters to the format the legacy entrypoint expects.
+    let
+      # Nixpkgs didn't use to classify the platforms as configuration. (??!)
+      config = removeAttrs parameters [ "hostPlatform" "buildPlatform" "overlays" "crossOverlays" ];
+
+      # From what I understand, elaboration isn't necessarily idempotent or good.
+      # For now we'll just do the minimum.
+      elaborateSomewhat = platform: if isString platform then { system = platform; } else platform;
+
+      hostPlatform = elaborateSomewhat parameters.hostPlatform;
+      buildPlatform = elaborateSomewhat parameters.buildPlatform;
+
+      isCross = parameters?buildPlatform && ! lib.systems.equals hostPlatform buildPlatform;
+    in
+      import ../top-level/default.nix {
+        localSystem = elaborateSomewhat (if isCross then parameters.buildPlatform else parameters.hostPlatform);
+        ${if isCross then "crossSystem" else null} = elaborateSomewhat parameters.hostPlatform;
+        overlays = parameters.overlays or [ ];
+        crossOverlays = parameters.crossOverlays or [ ];
+        inherit config;
+      };
+}
diff --git a/pkgs/abs/tests.nix b/pkgs/abs/tests.nix
new file mode 100644
index 000000000000..5fa4f04959c8
--- /dev/null
+++ b/pkgs/abs/tests.nix
@@ -0,0 +1,30 @@
+# Run:
+#   nix-shell -p nix-unit -I nixpkgs=.
+#   nix-unit pkgs/abs/tests.nix
+#
+# See also pkgs/test/top-level/default.nix
+let
+  nixpkgs = import ./default.nix;
+
+  legacyEntrypoint = import ../..;
+in
+{
+  "test native invocation matches legacy entrypoint" = {
+    expr = (nixpkgs.configure {
+      hostPlatform.system = "x86_64-linux";
+    }).hello.outPath;
+    expected = (legacyEntrypoint {
+      localSystem.system = "x86_64-linux";
+    }).hello.outPath;
+  };
+  "test cross invocation matches legacy entrypoint" = {
+    expr = (nixpkgs.configure {
+      buildPlatform = "aarch64-linux";
+      hostPlatform = "x86_64-linux";
+    }).hello.outPath;
+    expected = (legacyEntrypoint {
+      localSystem.system = "aarch64-linux";
+      crossSystem.system = "x86_64-linux";
+    }).hello.outPath;
+  };
+}
