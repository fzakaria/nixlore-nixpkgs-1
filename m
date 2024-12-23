From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xplayer: Fix GCC 14 build
Date: Mon, 23 Dec 2024 15:21:35 +0000
Message-ID: <367668.patch.b685ea0654cb@nixpkgs.nixlore.dev>
In-Reply-To: <367668@nixpkgs.nixlore.dev>
References: <367668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367668/commits/b685ea0654cbd8114e5ef166b476fd0c21edc3ec
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bacon-video-widget.c:1926:46: error: assignment to 'GstElement *' {aka 'struct _GstElement *'}
from incompatible pointer type 'GstObject *' {aka 'struct _GstObject *'} []
---
 pkgs/by-name/xp/xplayer/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/xp/xplayer/package.nix b/pkgs/by-name/xp/xplayer/package.nix
index 42088cf6fd76..d17b1f05b197 100644
--- a/pkgs/by-name/xp/xplayer/package.nix
+++ b/pkgs/by-name/xp/xplayer/package.nix
@@ -86,6 +86,13 @@ stdenv.mkDerivation rec {
     patchPythonScript $out/lib/xplayer/plugins/dbus/dbusservice.py
   '';
 
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=incompatible-pointer-types"
+      "-Wno-error=return-mismatch"
+    ];
+  };
+
   meta = with lib; {
     description = "Generic media player from Linux Mint";
     license = with licenses; [
