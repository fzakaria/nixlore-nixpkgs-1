From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.spark: init at 1.2.0
Date: Mon, 18 Nov 2024 18:17:41 +0000
Message-ID: <357047.patch.2a8b6e9721c0@nixpkgs.nixlore.dev>
In-Reply-To: <357047@nixpkgs.nixlore.dev>
References: <357047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357047/commits/2a8b6e9721c00ff20e6ac190d0b3054c62c6bf15
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix |  2 ++
 pkgs/shells/fish/plugins/spark.nix   | 26 ++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/spark.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 8967e9380d0b..d3a4a3661c16 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -62,6 +62,8 @@ lib.makeScope newScope (self: with self; {
 
   sdkman-for-fish = callPackage ./sdkman-for-fish.nix { };
 
+  spark = callPackage ./spark.nix { };
+
   sponge = callPackage ./sponge.nix { };
 
   tide = callPackage ./tide.nix { };
diff --git a/pkgs/shells/fish/plugins/spark.nix b/pkgs/shells/fish/plugins/spark.nix
new file mode 100644
index 000000000000..68b23fb55d01
--- /dev/null
+++ b/pkgs/shells/fish/plugins/spark.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+let
+  self = buildFishPlugin {
+    pname = "spark";
+    version = "1.2.0";
+
+    src = fetchFromGitHub {
+      owner = "jorgebucaran";
+      repo = "spark.fish";
+      rev = "refs/tags/${self.version}";
+      hash = "sha256-AIFj7lz+QnqXGMBCfLucVwoBR3dcT0sLNPrQxA5qTuU=";
+    };
+
+    meta = {
+      description = "Sparklines for Fish";
+      homepage = "https://github.com/jorgebucaran/spark.fish";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ theobori ];
+    };
+  };
+in
+self
