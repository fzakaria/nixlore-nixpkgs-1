From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mautrix-telegram: use ffmpeg-headless instead of ffmpeg-full
Date: Fri, 22 Nov 2024 18:23:46 +0000
Message-ID: <358225.patch.5aa904b61e7c@nixpkgs.nixlore.dev>
In-Reply-To: <358225@nixpkgs.nixlore.dev>
References: <358225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358225/commits/5aa904b61e7c60ba043a797e88245c4926b33142
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg-full was used for webp/webm support, but now they are
also enabled in ffmpeg-headless
---
 nixos/modules/services/matrix/mautrix-telegram.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
index 16a4046e1d3a..699f5dfa0a2b 100644
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ b/nixos/modules/services/matrix/mautrix-telegram.nix
@@ -137,7 +137,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
       after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      path = [ pkgs.lottieconverter pkgs.ffmpeg-full ];
+      path = [ pkgs.lottieconverter pkgs.ffmpeg-headless ];
 
       # mautrix-telegram tries to generate a dotfile in the home directory of
       # the running user if using a postgresql database:
