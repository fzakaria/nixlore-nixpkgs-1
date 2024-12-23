From: "@zimeg" <zim@o526.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.cowboy: init at 0-unstable-2021-05-11
Date: Mon, 23 Dec 2024 21:17:14 +0000
Message-ID: <367741.patch.fa58f0c5fc23@nixpkgs.nixlore.dev>
In-Reply-To: <367741@nixpkgs.nixlore.dev>
References: <367741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367741/commits/fa58f0c5fc239214a7507aed87b93cb6259dfd3a
X-GitHub-Login: zimeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index a44aec9b2e71..e78372b0c76d 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -173,6 +173,27 @@ in rec {
     };
   };
 
+  cowboy = mkTmuxPlugin {
+    pluginName = "cowboy";
+    version = "0-unstable-2021-05-11";
+    src = pkgs.fetchFromGitHub {
+      owner = "tmux-plugins";
+      repo = "tmux-cowboy";
+      rev = "75702b6d0a866769dd14f3896e9d19f7e0acd4f2";
+      hash = "sha256-KJNsdDLqT2Uzc25U4GLSB2O1SA/PThmDj9Aej5XjmJs=";
+    };
+    meta = {
+      homepage = "https://github.com/tmux-plugins/tmux-cowboy";
+      description = "Kill hanging processes fast";
+      longDescription = ''
+        Just kill that damned stale process! Send a signal to a process running inside a current pane.
+      '';
+      license = lib.licenses.mit;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ zimeg ];
+    };
+  };
+
   cpu = mkTmuxPlugin {
     pluginName = "cpu";
     version = "unstable-2023-01-06";
