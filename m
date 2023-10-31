From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shairport-sync: add xxd to the nativeBuildInputs
Date: Tue, 31 Oct 2023 21:15:14 +0000
Message-ID: <264667.patch.adf7ceeca5e7@nixpkgs.nixlore.dev>
In-Reply-To: <264667@nixpkgs.nixlore.dev>
References: <264667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264667/commits/adf7ceeca5e7b7c243937b37af2d87a4e30392ce
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is run while building shairport-sync and strictdeps means that it is
not added to the path in buildInputs

(cherry picked from commit c49eefdfe2216c13043c3b6ae507ed632fcf945b)
---
 pkgs/servers/shairport-sync/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
index e7f83db00940..c583fa4ceca7 100644
--- a/pkgs/servers/shairport-sync/default.nix
+++ b/pkgs/servers/shairport-sync/default.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
     # To achieve this, we coerce the output to a string to prevent
     # mkDerivation's splicing logic from kicking in.
     "${glib.dev}"
+  ] ++ optional enableAirplay2 [
+    unixtools.xxd
   ];
 
   makeFlags = [
@@ -83,7 +85,6 @@ stdenv.mkDerivation rec {
     libgcrypt
     libuuid
     ffmpeg
-    unixtools.xxd
   ]
   ++ optional stdenv.isLinux glib;
 
