From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] emilua: 0.4.3 -> 0.5.1
Date: Fri, 08 Dec 2023 12:42:07 +0000
Message-ID: <272898.patch.d69edc27461d@nixpkgs.nixlore.dev>
In-Reply-To: <272898@nixpkgs.nixlore.dev>
References: <272898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272898/commits/d69edc27461dbf32eef795c0825dd6dbcad9c67e
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index e8a41f60f259..78e7537b4eeb 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
   ];
 
   dontUseCmakeConfigure = true;
-  
+
   # Meson is no longer able to pick up Boost automatically.
   # https://github.com/NixOS/nixpkgs/issues/86131
   env = {
@@ -86,12 +86,12 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     (lib.mesonOption "version_suffix" "-nixpkgs1")  
     (lib.mesonBool "enable_http" true)
-	  (lib.mesonBool "enable_file_io" true)
-	  (lib.mesonBool "enable_io_uring" true)
-	  (lib.mesonBool "enable_tests" true)
-	  (lib.mesonBool "enable_manpages" true)
+    (lib.mesonBool "enable_file_io" true)
+    (lib.mesonBool "enable_io_uring" true)
+    (lib.mesonBool "enable_tests" true)
+    (lib.mesonBool "enable_manpages" true)
   ];
-  
+
   postPatch = ''
     pushd subprojects
     cp -r ${emilua-http-wrap} emilua-http
