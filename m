From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] mpvScripts.twitch-chat: treat script as directory-packaged
Date: Thu, 13 Mar 2025 03:19:11 +0000
Message-ID: <389421.patch.e92021f1cde0@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/e92021f1cde0351a9b9f8a1812171fb32834a642
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the screenshot from the source archive,
to avoid wasting space in the build cache and
in outputs downloaded by end-users.
---
 pkgs/applications/video/mpv/scripts/twitch-chat.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/twitch-chat.nix b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
index 16c7bfb6cf74..cdcadf2f9ead 100644
--- a/pkgs/applications/video/mpv/scripts/twitch-chat.nix
+++ b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
@@ -13,14 +13,12 @@ buildLua {
     owner = "CrendKing";
     repo = "mpv-twitch-chat";
     rev = "bb0c2e84675f4f1e0c221c8e1d3516b60242b985";
-    hash = "sha256-WyNPUiAs5U/vrjNbAgyqkfoxh9rabLmuZ1zG5uZYxaw=";
+    hash = "sha256-lnWYcr49koI60Su85OWbcxrARWTfXW2zIvfCZ6c3GtI=";
+
+    postFetch = "rm $out/screenshot.webp";
   };
 
-  installPhase = ''
-    runHook preInstall
-    install -D main.lua $out/share/mpv/scripts/twitch-chat.lua
-    runHook postInstall
-  '';
+  scriptPath = ".";
 
   runtime-dependencies = [ curl ];
 
