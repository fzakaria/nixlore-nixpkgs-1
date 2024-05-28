From: "paparodeo" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netsurf.libparserutils: use libiconv for darwin
Date: Tue, 28 May 2024 10:55:45 +0000
Message-ID: <315316.patch.7546fd6123cb@nixpkgs.nixlore.dev>
In-Reply-To: <315316@nixpkgs.nixlore.dev>
References: <315316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315316/commits/7546fd6123cb17ede0dc4014ab4aebb40ff4b7ee
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/libparserutils.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/netsurf/libparserutils.nix b/pkgs/applications/networking/browsers/netsurf/libparserutils.nix
index a7db88925768..73c8448f2604 100644
--- a/pkgs/applications/networking/browsers/netsurf/libparserutils.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libparserutils.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , perl
 , buildsystem
-, iconv
+, libiconv
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     perl
     buildsystem
-    iconv
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
   ];
 
   makeFlags = [
