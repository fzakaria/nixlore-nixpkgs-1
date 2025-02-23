From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.webtorrent-mpv-hook: pinned nodejs to nodejs_20
Date: Sun, 23 Feb 2025 19:55:22 +0000
Message-ID: <384595.patch.1ac3d939d95f@nixpkgs.nixlore.dev>
In-Reply-To: <384595@nixpkgs.nixlore.dev>
References: <384595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384595/commits/1ac3d939d95fb7fcf6c40eee34c1fa57e921ee77
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix b/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
index b423281a3ba3..f03af39cc0ce 100644
--- a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
+++ b/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
@@ -3,7 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   gitUpdater,
-  nodejs,
+  nodejs_20,
   python3,
 }:
 
@@ -20,7 +20,7 @@ buildNpmPackage rec {
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   postPatch = ''
-    substituteInPlace src/webtorrent.ts --replace-fail "node_path: 'node'" "node_path: '${lib.getExe nodejs}'"
+    substituteInPlace src/webtorrent.ts --replace-fail "node_path: 'node'" "node_path: '${lib.getExe nodejs_20}'"
     # This executable is just for telling non-Nix users how to install
     substituteInPlace package.json --replace-fail '"bin": "build/bin.mjs",' ""
     rm -rf src/bin.ts
