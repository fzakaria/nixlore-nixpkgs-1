From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flake.nix: Add lib.nixpkgs.mkPkgs
Date: Mon, 30 Sep 2024 08:39:21 +0000
Message-ID: <345459.patch.74c4935818ff@nixpkgs.nixlore.dev>
In-Reply-To: <345459@nixpkgs.nixlore.dev>
References: <345459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345459/commits/74c4935818ff3f6c69366b7c0a77e423f34aacb2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 53 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/flake.nix b/flake.nix
index 950eb2b5c4d1..627813a35ed6 100644
--- a/flake.nix
+++ b/flake.nix
@@ -76,6 +76,59 @@
               ];
             } // builtins.removeAttrs args [ "modules" ]
           );
+
+        /**
+          The public interface to the Nixpkgs package set
+
+          This sublibrary is part of the Nixpkgs flake, but not part of the Nixpkgs library.
+         */
+        # NOTE: Almost everything about Nixpkgs lives in the `pkgs` attribute set,
+        #       so we better make very sure that if we add something here it really
+        #       belongs here and we have a good plan for whatever kind of thing that is.
+        nixpkgs = {
+          /**
+            _Create the Nixpkgs package set_
+
+            See <https://nixos.org/manual/nixpkgs/unstable/index.html#sec-nixpkgs-function> for details descriptions of the arguments.
+
+            # Inputs
+
+            - `hostPlatform` (string or platform): The platform on which the packages will run.
+
+            - `buildPlatform` (string or platform): The platform on which the derivations are built. Default: `hostPlatform`.
+
+            - `config` (attrset): See <https://nixos.org/manual/nixpkgs/unstable/index.html#sec-nixpkgs-arguments-config>.
+
+            - `overlays` (list of functions): List of overlays layers used to modify Nixpkgs.
+
+            - `crossOverlays` (list of functions): List of overlays layers used to modify the host packages only.
+
+            # Return value
+
+            The "pkgs" attribute set, containing:
+            - packages
+            - package sets
+            - other things such as functions that rely on the package set
+            - `_type = "pkgs";`
+           */
+          # Note to developers:
+          # This intentionally omits legacy arguments like `localSystem`
+          # and `crossSystem`, so that the ecosystem moves towards a more
+          # consistent terminology and usage. Please don't add them.
+          # You won't be required to use this until perhaps we deprecate
+          # inputs.nixpkgs.outPath (used by `import`), which would require a
+          # change in Nix that may take another while.
+          mkPkgs = args@{
+            hostPlatform,
+            buildPlatform ? null, # default handled downstream
+            config ? null, # default handled downstream
+            overlays ? null, # default handled downstream
+            crossOverlays ? null, # default handled downstream
+            stdenvStages ? null, # default handled downstream
+          }:
+            import ./pkgs/top-level/default.nix args;
+        };
+
       });
 
       checks = forAllSystems (system: {
