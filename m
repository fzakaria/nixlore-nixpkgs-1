From: "the-furry-hubofeverything" <hubblethewolverine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird-ui: fix broken systray icon path
Date: Sun, 26 Nov 2023 15:42:56 +0000
Message-ID: <270170.patch.9fc1b4b395e5@nixpkgs.nixlore.dev>
In-Reply-To: <270170@nixpkgs.nixlore.dev>
References: <270170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270170/commits/9fc1b4b395e5cc9adad8e18e529a2133cb0a06cb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves build failure

(cherry picked from commit 19b442691f9ad2f6b173a33dfce56f1d21cc2a93)
---
 pkgs/tools/networking/netbird/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
index 0cd954cca380..c74d08029986 100644
--- a/pkgs/tools/networking/netbird/default.nix
+++ b/pkgs/tools/networking/netbird/default.nix
@@ -89,7 +89,7 @@ buildGoModule rec {
       '')
       modules) + lib.optionalString (stdenv.isLinux && ui) ''
     mkdir -p $out/share/pixmaps
-    cp $src/client/ui/disconnected.png $out/share/pixmaps/netbird.png
+    cp $src/client/ui/netbird-systemtray-default.png $out/share/pixmaps/netbird.png
 
     mkdir -p $out/share/applications
     cp $src/client/ui/netbird.desktop $out/share/applications/netbird.desktop
