From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! atuin: 18.2.0 -> 18.3.0
Date: Tue, 11 Jun 2024 16:49:22 +0000
Message-ID: <319101.patch.4ea4df3cae44@nixpkgs.nixlore.dev>
In-Reply-To: <319101@nixpkgs.nixlore.dev>
References: <319101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319101/commits/4ea4df3cae44c9fac9b85eadcdd63e1db9215f27
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index ba755a626925..e6f35b9fc7fb 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -4,6 +4,7 @@
 , installShellFiles
 , rustPlatform
 , libiconv
+, protobuf
 , darwin
 , nixosTests
 }:
@@ -29,10 +30,17 @@ rustPlatform.buildRustPackage rec {
   # for distribution builds. List all other default features.
   buildNoDefaultFeatures = true;
   buildFeatures = [
-    "client" "sync" "server" "clipboard"
+    "client"
+    "sync"
+    "server"
+    "clipboard"
+    "daemon"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    protobuf
+  ];
 
   buildInputs = lib.optionals stdenv.isDarwin [
     libiconv
@@ -62,6 +70,8 @@ rustPlatform.buildRustPackage rec {
     "--skip=multi_user_test"
     # Tries to touch files
     "--skip=build_aliases"
+    # impure
+    "--skip=build_vars"
   ];
 
   meta = with lib; {
