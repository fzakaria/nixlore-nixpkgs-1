From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mpvScripts.twitch-chat: avoid explicit recursion when unnecessary
Date: Sun, 09 Mar 2025 15:51:36 +0000
Message-ID: <388458.patch.fc2c0fcab1f8@nixpkgs.nixlore.dev>
In-Reply-To: <388458@nixpkgs.nixlore.dev>
References: <388458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388458/commits/fc2c0fcab1f8b3d112e6e46fd2c6a447ef6e0cc2
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/twitch-chat.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/twitch-chat.nix b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
index 35f369cf54a2..16c7bfb6cf74 100644
--- a/pkgs/applications/video/mpv/scripts/twitch-chat.nix
+++ b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
@@ -5,7 +5,7 @@
   lib,
   nix-update-script,
 }:
-buildLua (finalAttrs: {
+buildLua {
   pname = "twitch-chat";
   version = "0-unstable-2024-06-23";
 
@@ -34,4 +34,4 @@ buildLua (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.naho ];
   };
-})
+}
