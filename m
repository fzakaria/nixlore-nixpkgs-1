From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpng: add a hook for libpng-config users
Date: Mon, 19 May 2025 16:38:39 +0000
Message-ID: <408783.patch.1f0895a6cd1e@nixpkgs.nixlore.dev>
In-Reply-To: <408783@nixpkgs.nixlore.dev>
References: <408783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408783/commits/1f0895a6cd1e76d039658849ab21eb3ac451ba96
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes cross-compilation scenarios much easier.
---
 pkgs/development/libraries/libpng/default.nix   | 4 ++++
 pkgs/development/libraries/libpng/setup-hook.sh | 4 ++++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/development/libraries/libpng/setup-hook.sh

diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
index 42846a114cb5..987143922c3c 100644
--- a/pkgs/development/libraries/libpng/default.nix
+++ b/pkgs/development/libraries/libpng/default.nix
@@ -44,6 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # package consumers may want to run @dev@/bin/libpng-config,
+  # so add that directory to $PATH using a hook
+  setupHook = ./setup-hook.sh;
+
   passthru = {
     inherit zlib;
 
diff --git a/pkgs/development/libraries/libpng/setup-hook.sh b/pkgs/development/libraries/libpng/setup-hook.sh
new file mode 100644
index 000000000000..eb918eb69920
--- /dev/null
+++ b/pkgs/development/libraries/libpng/setup-hook.sh
@@ -0,0 +1,4 @@
+libpngConfigToPATH() {
+    PATH="@dev@/bin:$PATH"
+}
+postHooks+=(libpngConfigToPATH)
