From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] genealogos-cli: move to pkgs/by-name
Date: Thu, 20 Mar 2025 20:05:13 +0000
Message-ID: <391651.patch.991266894763@nixpkgs.nixlore.dev>
In-Reply-To: <391651@nixpkgs.nixlore.dev>
References: <391651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391651/commits/991266894763eb13580c52852432ec1812143176
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genealogos-cli/package.nix    | 55 ++++++++++++++++
 pkgs/development/tools/genealogos/default.nix | 63 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 58 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/ge/genealogos-cli/package.nix
 delete mode 100644 pkgs/development/tools/genealogos/default.nix

diff --git a/pkgs/by-name/ge/genealogos-cli/package.nix b/pkgs/by-name/ge/genealogos-cli/package.nix
new file mode 100644
index 000000000000..b4335cb7f497
--- /dev/null
+++ b/pkgs/by-name/ge/genealogos-cli/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  pkg-config,
+  openssl,
+  crate ? "cli",
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "genealogos-${crate}";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "tweag";
+    repo = "genealogos";
+    tag = "v${version}";
+    hash = "sha256-EQrKInsrqlpjySX6duylo++2qwglB3EqGfLFJucOQM8=";
+    # Genealogos' fixture tests contain valid nix store paths, and are thus incompatible with a fixed-output-derivation.
+    # To avoid this, we just remove the tests
+    postFetch = ''
+      rm -r $out/genealogos/tests/
+    '';
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-R3HQXPpTtqgXfc7nLNdJp5zUMEpfccKWOQtS5Y786Jc=";
+
+  cargoBuildFlags = [
+    "-p"
+    "genealogos-${crate}"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  # Since most tests were removed, just skip testing
+  doCheck = false;
+
+  meta = {
+    description = "Nix sbom generator";
+    homepage = "https://github.com/tweag/genealogos";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ erin ];
+    changelog = "https://github.com/tweag/genealogos/blob/${src.tag}/CHANGELOG.md";
+    mainProgram =
+      {
+        api = "genealogos-api";
+        cli = "genealogos";
+      }
+      .${crate};
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/genealogos/default.nix b/pkgs/development/tools/genealogos/default.nix
deleted file mode 100644
index bbd360d659ae..000000000000
--- a/pkgs/development/tools/genealogos/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-
-  pkg-config,
-  openssl,
-}:
-let
-  mkGenealogosPackage =
-    {
-      crate ? "cli",
-    }:
-    rustPlatform.buildRustPackage rec {
-      pname = "genealogos-${crate}";
-      version = "1.0.0";
-
-      src = fetchFromGitHub {
-        owner = "tweag";
-        repo = "genealogos";
-        tag = "v${version}";
-        hash = "sha256-EQrKInsrqlpjySX6duylo++2qwglB3EqGfLFJucOQM8=";
-        # Genealogos' fixture tests contain valid nix store paths, and are thus incompatible with a fixed-output-derivation.
-        # To avoid this, we just remove the tests
-        postFetch = ''
-          rm -r $out/genealogos/tests/
-        '';
-      };
-
-      useFetchCargoVendor = true;
-      cargoHash = "sha256-R3HQXPpTtqgXfc7nLNdJp5zUMEpfccKWOQtS5Y786Jc=";
-
-      cargoBuildFlags = [
-        "-p"
-        "genealogos-${crate}"
-      ];
-
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [ openssl ];
-
-      # Since most tests were removed, just skip testing
-      doCheck = false;
-
-      meta = {
-        description = "Nix sbom generator";
-        homepage = "https://github.com/tweag/genealogos";
-        license = lib.licenses.mit;
-        maintainers = with lib.maintainers; [ erin ];
-        changelog = "https://github.com/tweag/genealogos/blob/${src.tag}/CHANGELOG.md";
-        mainProgram =
-          {
-            api = "genealogos-api";
-            cli = "genealogos";
-          }
-          .${crate};
-        platforms = lib.platforms.unix;
-      };
-    };
-in
-{
-  genealogos-cli = mkGenealogosPackage { };
-  genealogos-api = mkGenealogosPackage { crate = "api"; };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c0963d06bed..33789da3a9c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1000,7 +1000,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa VideoToolbox;
   };
 
-  inherit (callPackage ../development/tools/genealogos { }) genealogos-cli genealogos-api;
+  genealogos-api = genealogos-cli.override {
+    crate = "api";
+  };
 
   # This is to workaround gfal2-python broken against Python 3.12 or later.
   # TODO: Remove these lines after solving the breakage.
