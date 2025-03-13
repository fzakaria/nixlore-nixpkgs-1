From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] mpvScripts.twitch-chat: avoid explicit recursion when unnecessary
Date: Thu, 13 Mar 2025 03:19:10 +0000
Message-ID: <389421.patch.4c05c48a1360@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/4c05c48a13608f7e16925b094e81e19f399c560f
X-GitHub-Login: sandptel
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
