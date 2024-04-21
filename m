From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] doc/doc-support/generate-function-docs.nix: Add name parameter
Date: Sun, 21 Apr 2024 22:01:33 +0000
Message-ID: <305847.patch.3114522c84ed@nixpkgs.nixlore.dev>
In-Reply-To: <305847@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847/commits/3114522c84ed80bf050e88aeacec28a26bb95fe8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/generate-function-docs.nix | 5 ++---
 doc/doc-support/lib-docs.nix               | 1 +
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/doc-support/generate-function-docs.nix b/doc/doc-support/generate-function-docs.nix
index 59b71cee19d2..b3870a7b424f 100644
--- a/doc/doc-support/generate-function-docs.nix
+++ b/doc/doc-support/generate-function-docs.nix
@@ -1,6 +1,6 @@
 # Generates the documentation for library functions via nixdoc.
 
-{ pkgs, nixpkgs, libsets, library, src }:
+{ pkgs, nixpkgs, libsets, library, src, name }:
 
 with pkgs;
 
@@ -8,8 +8,7 @@ let
   locationsJSON = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets library; };
 in
 stdenv.mkDerivation {
-  name = "nixpkgs-lib-docs";
-  inherit src;
+  inherit src name;
 
   buildInputs = [ nixdoc ];
   installPhase = ''
diff --git a/doc/doc-support/lib-docs.nix b/doc/doc-support/lib-docs.nix
index 5599e94b4679..42ef0aadfae9 100644
--- a/doc/doc-support/lib-docs.nix
+++ b/doc/doc-support/lib-docs.nix
@@ -4,4 +4,5 @@ import ./generate-function-docs.nix {
   inherit pkgs nixpkgs libsets;
   library = pkgs.lib;
   src = ../../lib;
+  name = "nixpkgs-lib-docs";
 }
