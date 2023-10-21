From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nordic: propagate sddm qt dependencies to user env
Date: Sat, 21 Oct 2023 14:28:01 +0000
Message-ID: <262552.patch.ef1e70356bf3@nixpkgs.nixlore.dev>
In-Reply-To: <262552@nixpkgs.nixlore.dev>
References: <262552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262552/commits/ef1e70356bf389f18d0a76ab552ffc151df5c062
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise sddm cannot find them. Putting them in buildInputs is not enough.
---
 pkgs/data/themes/nordic/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index 8768aee86a11..abda1dec6302 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -83,7 +83,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ jdupes ];
 
-  buildInputs = [
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
     breeze-icons
     plasma-framework
     plasma-workspace
@@ -92,8 +93,6 @@ stdenv.mkDerivation rec {
 
   dontWrapQtApps = true;
 
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
   installPhase = ''
     runHook preInstall
 
