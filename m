From: "jthulhu" <adrien.lc.mathieu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lean4: 4.10.0 -> 4.12.0
Date: Sat, 26 Oct 2024 17:04:22 +0000
Message-ID: <351485.patch.8dde7cab6315@nixpkgs.nixlore.dev>
In-Reply-To: <351485@nixpkgs.nixlore.dev>
References: <351485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351485/commits/8dde7cab6315472271b146a4ffbd67f9b95ff9cf
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/lean4/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/lean4/default.nix b/pkgs/applications/science/logic/lean4/default.nix
index cc05d0dbd33b..10cacb70c0a4 100644
--- a/pkgs/applications/science/logic/lean4/default.nix
+++ b/pkgs/applications/science/logic/lean4/default.nix
@@ -4,19 +4,21 @@
 , fetchFromGitHub
 , git
 , gmp
+, cadical
+, libuv
 , perl
 , testers
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.10.0";
+  version = "4.12.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lNWr84aeVpI/p/oxkNAUlUMUROGGzHAkb2D9q8BzHeA=";
+    hash = "sha256-O2Egyh2D0TfQWzQKfHUeAh7qAjMfeLVwXwGUw5QqcvE=";
   };
 
   postPatch = ''
@@ -38,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gmp
+    cadical
+    libuv
   ];
 
   nativeCheckInputs = [
