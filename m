From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zssh: fix build
Date: Sat, 08 Mar 2025 12:00:15 +0000
Message-ID: <388185.patch.7e93f61a76d8@nixpkgs.nixlore.dev>
In-Reply-To: <388185@nixpkgs.nixlore.dev>
References: <388185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388185/commits/7e93f61a76d8bbf91a340a8f6f2b094192615573
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zssh/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zssh/package.nix b/pkgs/by-name/zs/zssh/package.nix
index 3720976f055f..8d1c933b140a 100644
--- a/pkgs/by-name/zs/zssh/package.nix
+++ b/pkgs/by-name/zs/zssh/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   readline,
+  autoreconfHook,
 }:
 
 let
@@ -17,6 +18,7 @@ stdenv.mkDerivation rec {
     sha256 = "06z73iq59lz8ibjrgs7d3xl39vh9yld1988yx8khssch4pw41s52";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ readline ];
 
   patches = [
@@ -30,9 +32,13 @@ stdenv.mkDerivation rec {
 
   patchFlags = [ "-p0" ];
 
+  postPatch = ''
+    sed -i 1i'#include <pty.h>' openpty.c
+  '';
+
   # The makefile does not create the directories
   postBuild = ''
-    install -dm755 "$out"/{bin,man/man1}
+    install -dm755 "$out"/{bin,share/man/man1}
   '';
 
   meta = {
