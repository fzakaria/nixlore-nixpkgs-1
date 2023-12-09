From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpvScripts.{acompressor, auto{crop,deint,load}}: dontUnpack
Date: Sat, 09 Dec 2023 15:34:54 +0000
Message-ID: <273155.patch.fd1fed39d26a@nixpkgs.nixlore.dev>
In-Reply-To: <273155@nixpkgs.nixlore.dev>
References: <273155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273155/commits/fd1fed39d26a1db7373ff452297db583273ee695
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/mpv.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpv.nix b/pkgs/applications/video/mpv/scripts/mpv.nix
index e8bf87b96564..06e9ccb4d74a 100644
--- a/pkgs/applications/video/mpv/scripts/mpv.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv.nix
@@ -4,14 +4,17 @@
 }:
 
 let mkBuiltin = name: args:
-  buildLua (lib.attrsets.recursiveUpdate rec {
+  let srcPath = "TOOLS/lua/${name}.lua";
+  in buildLua (lib.attrsets.recursiveUpdate rec {
     inherit (mpv-unwrapped) src version;
     pname = "mpv-${name}";
-    scriptPath = "TOOLS/lua/${name}.lua";
+
+    dontUnpack = true;
+    scriptPath = "${src}/${srcPath}";
 
     meta = with lib; {
       inherit (mpv-unwrapped.meta) license;
-      homepage = "https://github.com/mpv-player/mpv/blob/v${version}/${scriptPath}";
+      homepage = "https://github.com/mpv-player/mpv/blob/v${version}/${srcPath}";
     };
   } args);
 
