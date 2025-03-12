From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.kanagawa: init at 0-unstable-2025-02-10
Date: Wed, 12 Mar 2025 17:48:14 +0000
Message-ID: <389296.patch.aaba589863f4@nixpkgs.nixlore.dev>
In-Reply-To: <389296@nixpkgs.nixlore.dev>
References: <389296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389296/commits/aaba589863f4275423cd4f4083a20363e7d17249
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 7f90ffe6a173..40d11e14dcbb 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -339,6 +339,25 @@ in rec {
     };
   };
 
+  kanagawa = mkTmuxPlugin rec {
+    pluginName = "kanagawa";
+    version = "0-unstable-2025-02-10";
+    src = fetchFromGitHub {
+      owner = "Nybkox";
+      repo = "tmux-kanagawa";
+      rev = "5440b9476627bf5f7f3526156a17ae0e3fd232dd";
+      hash = "sha256-sFL9/PMdPJxN7tgpc4YbUHW4PkCXlKmY7a7gi7PLcn8=";
+    };
+    meta = {
+      homepage = "https://github.com/Nybkox/tmux-kanagawa";
+      downloadPage = "https://github.com/Nybkox/tmux-kanagawa";
+      description = "Feature packed kanagawa theme for tmux!";
+      license = lib.licenses.mit;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ FKouhai ];
+    };
+  };
+
   logging = mkTmuxPlugin {
     pluginName = "logging";
     version = "unstable-2019-04-19";
