From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mpvScripts.mpv-notify-send: fix build when wrapping
Date: Thu, 29 Aug 2024 13:17:11 +0000
Message-ID: <338180.patch.2b7571a7a055@nixpkgs.nixlore.dev>
In-Reply-To: <338180@nixpkgs.nixlore.dev>
References: <338180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338180/commits/2b7571a7a055d20b0fb9b8cadf994b96d912ee12
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/mpv-notify-send.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
index b103a45d275b..523914543900 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
@@ -31,7 +31,7 @@ buildLua rec {
     "--prefix"
     "PATH"
     ":"
-    (lib.makeBinPath libnotify)
+    (lib.makeBinPath [ libnotify ])
   ];
 
   passthru.updateScript = unstableGitUpdater { };
