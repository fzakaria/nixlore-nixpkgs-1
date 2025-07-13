From: "vaavaav" <the.jprp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-nvim: init at 2025-07-13
Date: Sun, 13 Jul 2025 17:24:33 +0000
Message-ID: <424866.patch.73cc930799a8@nixpkgs.nixlore.dev>
In-Reply-To: <424866@nixpkgs.nixlore.dev>
References: <424866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424866/commits/73cc930799a8ac6de18ffaf7a8d04f3d2eb9a08b
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 91762e864c09..8ea04730f4e0 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1004,6 +1004,26 @@ in
     };
   };
 
+  tmux-nvim = mkTmuxPlugin {
+    pluginName = "tmux-nvim";
+    rtpFilePath = "tmux.nvim.tmux";
+    version = "unstable-2025-07-13";
+    src = fetchFromGitHub {
+      owner = "aserowy";
+      repo = "tmux.nvim";
+      rev = "2c1c3be0ef287073cef963f2aefa31a15c8b9cd8";
+      hash = "sha256-/XIjqQr9loWVTXZDaZx2bSQgco46z7yam50dCnM5p1U=";
+    };
+
+    meta = {
+      homepage = "https://github.com/aserowy/tmux.nvim";
+      description = "tmux integration for nvim features pane movement and resizing from within nvim";
+      license = lib.licenses.mit;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ vaavaav ];
+    };
+  };
+
   weather = mkTmuxPlugin {
     pluginName = "weather";
     rtpFilePath = "tmux-weather.tmux";
