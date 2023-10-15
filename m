From: =?utf-8?q?Ariel_N=C3=BA=C3=B1ez?= <54999+ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update to latest
Date: Sun, 15 Oct 2023 20:39:19 +0000
Message-ID: <261273.patch.194b3c3980b5@nixpkgs.nixlore.dev>
In-Reply-To: <261273@nixpkgs.nixlore.dev>
References: <261273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261273/commits/194b3c3980b56ca9029e85e9fc5627af2dc5b934
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/arcan/arcan/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
index 9fb3e9c8c7db..a6913f6ebeb4 100644
--- a/pkgs/desktops/arcan/arcan/default.nix
+++ b/pkgs/desktops/arcan/arcan/default.nix
@@ -47,7 +47,7 @@
 , useBuiltinLua ? true
 , useStaticFreetype ? false
 , useStaticLibuvc ? false
-, useStaticOpenAL ? true
+, useStaticOpenAL ? false
 , useStaticSqlite ? false
 }:
 
@@ -62,8 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "letoram";
     repo = "arcan";
-    rev = "f6a8eb6b0b6276a0ec3e162072681f236194ba33";
-    hash = "sha256-k/+mbJZc4lSaOejIQBytjpA9kOPIOaCuFGGoY+8PaFs=";
+    rev = "e8a484e7f6cca019174573885876997d56fb7927";
+    hash = "sha256-k/+mbJZc2lSaOejIQBytjpA9kOPIOaCuFGGoY+8PaFs=";
   };
 
   nativeBuildInputs = [
@@ -116,10 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # Nixpkgs-specific: redirect vendoring
-    ./000-openal.patch
-    ./001-luajit.patch
-    ./002-libuvc.patch
   ];
 
   # Emulate external/git/clone.sh
