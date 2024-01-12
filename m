From: "Edman P. Anjos" <edmanjos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set an rtpFilePath on tmuxPlugins.weather
Date: Fri, 12 Jan 2024 20:21:40 +0000
Message-ID: <280573.patch.b25ae241d3fb@nixpkgs.nixlore.dev>
In-Reply-To: <280573@nixpkgs.nixlore.dev>
References: <280573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280573/commits/b25ae241d3fb0157cb684d72a8154889f6e36f91
X-GitHub-Login: edman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default RTP file path becomes `weather.tmux`, which does not exist. Set it to `tmux-weather.tmux` instead.
---
 pkgs/misc/tmux-plugins/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index be2653b3782e..a7616d5f081d 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -695,6 +695,7 @@ in rec {
 
   weather = mkTmuxPlugin {
     pluginName = "weather";
+    rtpFilePath = "tmux-weather.tmux";
     version = "unstable-2020-02-08";
     src = fetchFromGitHub {
       owner = "xamut";
