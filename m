From: "21CSM" <81891917+21CSM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lollypop: switch youtubeSupport dependency to yt-dlp
Date: Tue, 06 Aug 2024 09:15:44 +0000
Message-ID: <332668.patch.7c938ff2f7c1@nixpkgs.nixlore.dev>
In-Reply-To: <332668@nixpkgs.nixlore.dev>
References: <332668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332668/commits/7c938ff2f7c15d7e6d58fc80ddece31da315dc25
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #326377

(cherry picked from commit c3aa859ebcd96a40141e08be64e17bb2d4a2da08)
---
 pkgs/applications/audio/lollypop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/lollypop/default.nix b/pkgs/applications/audio/lollypop/default.nix
index 1b833425610d..71cd10428653 100644
--- a/pkgs/applications/audio/lollypop/default.nix
+++ b/pkgs/applications/audio/lollypop/default.nix
@@ -70,7 +70,7 @@ python3.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python3.pkgs;
     [ beautifulsoup4 pillow pycairo pygobject3 ]
     ++ lib.optional lastFMSupport pylast
-    ++ lib.optional youtubeSupport youtube-dl
+    ++ lib.optional youtubeSupport yt-dlp
     ++ lib.optional kid3Support pkgs.kid3;
 
   postPatch = ''
