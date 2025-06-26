From: "nikhil.singh" <nik.singh710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.minimal-tmux-status: init at unstable-2025-06-04
Date: Thu, 26 Jun 2025 11:59:22 +0000
Message-ID: <420215.patch.e5eda90da8e8@nixpkgs.nixlore.dev>
In-Reply-To: <420215@nixpkgs.nixlore.dev>
References: <420215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420215/commits/e5eda90da8e8c8bb9d30e62c9ccb01b44a556ee2
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/misc/tmux-plugins/default.nix

Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/misc/tmux-plugins/default.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 9eefc01cd093..cbde8d37acae 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -451,6 +451,33 @@ in
     };
   };
 
+  minimal-tmux-status = mkTmuxPlugin {
+    pluginName = "minimal-tmux-status";
+    rtpFilePath = "minimal.tmux";
+    version = "0-unstable-2025-06-04";
+    src = fetchFromGitHub {
+      owner = "niksingh710";
+      repo = "minimal-tmux-status";
+      rev = "de2bb049a743e0f05c08531a0461f7f81da0fc72";
+      hash = "sha256-0gXtFVan+Urb79AjFOjHdjl3Q73m8M3wFSo3ZhjxcBA=";
+    };
+    meta = {
+      description = "Minimal tmux status line plugin with prefix key indicator";
+      longDescription = ''
+        minimal-tmux-status is a lightweight plugin for tmux that provides a simple, customizable status line.
+        In addition to basic session info, it shows whether the tmux prefix key is currently pressed, helping users
+        quickly identify the prefix state. Designed to be minimal in appearance and dependencies, it is ideal for users
+        who want essential information without clutter.
+      '';
+      homepage = "https://github.com/niksingh710/minimal-tmux-status.git";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        niksingh710
+      ];
+      platforms = lib.platforms.unix;
+    };
+  };
+
   mode-indicator = mkTmuxPlugin rec {
     pluginName = "mode-indicator";
     version = "unstable-2021-10-01";
