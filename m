From: "Sander Hollaar" <sander@humilis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: update hash
Date: Sat, 01 Mar 2025 16:54:10 +0000
Message-ID: <386145.patch.c36c647cfb37@nixpkgs.nixlore.dev>
In-Reply-To: <386145@nixpkgs.nixlore.dev>
References: <386145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386145/commits/c36c647cfb37c27ce19f670ac5a07012f6e50247
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update hash to fix:
building '/nix/store/j85bnbdcwx3sj9n15wgh1c18nq1qnhnr-source.drv'...
error: hash mismatch in fixed-output derivation '/nix/store/j85bnbdcwx3sj9n15wgh1c18nq1qnhnr-source.drv':
         specified: sha256-MHxGL7NFa6+QexeBITy0WPcBLCO6NrnPOEBlJMF7iZA=
            got:    sha256-9eveHCX/v9/oYFQD7VldPAVrCNU8jviKZ3tguk6cwS4=
error: 1 dependencies of derivation '/nix/store/kz0lm236ml3z16c195fsncvnjrysp760-servo-0-unstable-2025-02-20.drv' failed to build
---
 pkgs/by-name/se/servo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 964327bff313..db3c531ee7ee 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -62,17 +62,17 @@ in
 
 rustPlatform.buildRustPackage {
   pname = "servo";
-  version = "0-unstable-2025-02-27";
+  version = "0-unstable-2025-03-01";
 
   src = fetchFromGitHub {
     owner = "servo";
     repo = "servo";
-    rev = "0065e63190dba501d23c16759a2a1ea1e8f15cd8";
-    hash = "sha256-5VvKGNBJ+1bWW9XcXk0DU0owBmdkTpX8voAVO4QMdrQ=";
+    rev = "5fa014d389f4d47c76f5a82e6c06b73338b1a4ff";
+    hash = "sha256-Jc4R7ZMCvB6KaQq6hXz0cW/gQANGD7yv8hnhWXTWZRg=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-mfOzlqRAVR7O7uWn27pwccXp+WRl5BEO3l0KEyzjmUc=";
+  cargoHash = "sha256-O7M1NJRaUPyh1+i8Ab2vvCwHMLBSMfwgEkfFCuIA9TA=";
 
   postPatch = ''
     # Remap absolute path between modules to include SEMVER
