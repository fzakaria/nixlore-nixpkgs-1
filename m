From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] taskwarrior3: put preConfigure near postPatch
Date: Thu, 28 Nov 2024 16:48:24 +0000
Message-ID: <359893.patch.82785b7c6001@nixpkgs.nixlore.dev>
In-Reply-To: <359893@nixpkgs.nixlore.dev>
References: <359893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359893/commits/82785b7c6001e34a60356015b488bf633c4d1150
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the former runs right after the later, and they are related to `src`.
---
 pkgs/by-name/ta/taskwarrior3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index b55d78619339..ca64d91c0260 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -36,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "xdg-open" "${lib.getBin xdg-utils}/bin/xdg-open"
   '';
 
+  preConfigure = ''
+    export CMAKE_PREFIX_PATH="${corrosion}:$CMAKE_PREFIX_PATH"
+  '';
+
   nativeBuildInputs = [
     cmake
     libuuid
@@ -50,10 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   checkTarget = "build_tests";
 
-  preConfigure = ''
-    export CMAKE_PREFIX_PATH="${corrosion}:$CMAKE_PREFIX_PATH"
-  '';
-
   postInstall = ''
     # ZSH is installed automatically from some reason, only bash and fish need
     # manual installation
