From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitSetupHook: init
Date: Sun, 27 Apr 2025 16:58:48 +0000
Message-ID: <402320.patch.05401247c609@nixpkgs.nixlore.dev>
In-Reply-To: <402320@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320/commits/05401247c6096fcd2bd592a4a8f26454c3957f8e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitSetupHook/gitSetupHook.sh | 10 ++++++++++
 pkgs/by-name/gi/gitSetupHook/package.nix     | 14 ++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitSetupHook/gitSetupHook.sh
 create mode 100644 pkgs/by-name/gi/gitSetupHook/package.nix

diff --git a/pkgs/by-name/gi/gitSetupHook/gitSetupHook.sh b/pkgs/by-name/gi/gitSetupHook/gitSetupHook.sh
new file mode 100644
index 000000000000..92f56afd4970
--- /dev/null
+++ b/pkgs/by-name/gi/gitSetupHook/gitSetupHook.sh
@@ -0,0 +1,10 @@
+# shellcheck shell=bash
+
+gitSetup () {
+    GIT_CONFIG_GLOBAL=$(mktemp -t gitconfig.XXXXXX)
+    export GIT_CONFIG_GLOBAL
+    @gitMinimal@ config --global user.name GitSetupHook
+    @gitMinimal@ config --global user.email GitSetupHook@nixpkgs.invalid
+}
+
+postHooks+=(gitSetup)
diff --git a/pkgs/by-name/gi/gitSetupHook/package.nix b/pkgs/by-name/gi/gitSetupHook/package.nix
new file mode 100644
index 000000000000..b03b6490366d
--- /dev/null
+++ b/pkgs/by-name/gi/gitSetupHook/package.nix
@@ -0,0 +1,14 @@
+{
+  lib,
+  gitMinimal,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "gitSetupHook";
+
+  substitutions = {
+    gitMinimal = lib.getExe gitMinimal;
+  };
+
+} ./gitSetupHook.sh
