From: "Edman P. Anjos" <edmanjos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set an rtpFilePath on tmuxPlugins.weather
Date: Fri, 02 Feb 2024 22:42:29 +0000
Message-ID: <285909.patch.e83bddcbf9d9@nixpkgs.nixlore.dev>
In-Reply-To: <285909@nixpkgs.nixlore.dev>
References: <285909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285909/commits/e83bddcbf9d984b8d8cc6e1fdc9fd06e078eb9bb
X-GitHub-Login: edman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default RTP file path becomes `weather.tmux`, which does not exist. Set it to `tmux-weather.tmux` instead.
---
 pkgs/misc/tmux-plugins/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 9e6bf4911342..04b980765eba 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -770,6 +770,7 @@ in rec {
 
   weather = mkTmuxPlugin {
     pluginName = "weather";
+    rtpFilePath = "tmux-weather.tmux";
     version = "unstable-2020-02-08";
     src = fetchFromGitHub {
       owner = "xamut";
