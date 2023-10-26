From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxModules.vod: Patch MAX_CLIPS variable
Date: Thu, 26 Oct 2023 20:23:06 +0000
Message-ID: <263644.patch.f2efd2e9bce5@nixpkgs.nixlore.dev>
In-Reply-To: <263644@nixpkgs.nixlore.dev>
References: <263644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263644/commits/f2efd2e9bce544298e8afa059abae69efcf55fa7
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old limit was only 128 and this breaks some applications like e.g.
Frigate where playlists become bigger than that. According to upstream
you should just change the variable yourself if needed.

See this issue: https://github.com/kaltura/nginx-vod-module/issues/238
---
 pkgs/servers/http/nginx/modules.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 310989387998..542ff0796ad5 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -986,7 +986,11 @@ let self = {
       owner = "kaltura";
       repo = "nginx-vod-module";
       rev = "1.32";
-      hash = "sha256-uBZtzh+IvBFNU/9oQ3KmX65Eog2CrI5LYN8sKaqjJhE=";
+      hash = "sha256-ZpG0oj60D3o7/7uyE8AybCiOtncVe1Jnjaz22sIFypk=";
+      postFetch = ''
+        substituteInPlace $out/vod/media_set.h \
+          --replace "MAX_CLIPS (128)" "MAX_CLIPS (1024)"
+      '';
     };
 
     inputs = [ ffmpeg fdk_aac openssl libxml2 libiconv ];
