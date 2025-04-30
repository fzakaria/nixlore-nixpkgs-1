From: "1adept" <69433209+1adept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] foot: add `passthru.updateScript`
Date: Wed, 30 Apr 2025 14:42:14 +0000
Message-ID: <403074.patch.79721c691f1d@nixpkgs.nixlore.dev>
In-Reply-To: <403074@nixpkgs.nixlore.dev>
References: <403074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403074/commits/79721c691f1d0a6c45e108de9416bbe155f4c2f2
X-GitHub-Login: 1adept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updates foot itself and subpackage
---
 pkgs/by-name/fo/foot/package.nix | 3 +++
 pkgs/by-name/fo/foot/update.sh   | 6 ++++++
 2 files changed, 9 insertions(+)
 create mode 100755 pkgs/by-name/fo/foot/update.sh

diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
index 34d21354f255..a796a807b96c 100644
--- a/pkgs/by-name/fo/foot/package.nix
+++ b/pkgs/by-name/fo/foot/package.nix
@@ -200,6 +200,9 @@ stdenv.mkDerivation {
     "themes"
   ];
 
+  passthru = { inherit stimulusGenerator; };
+  passthru.updateScript = ./update.sh;
+
   passthru.tests = {
     clang-default-compilation = foot.override {
       inherit (llvmPackages) stdenv;
diff --git a/pkgs/by-name/fo/foot/update.sh b/pkgs/by-name/fo/foot/update.sh
new file mode 100755
index 000000000000..2af7c8398d19
--- /dev/null
+++ b/pkgs/by-name/fo/foot/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash
+#!nix-shell -p nix-update
+
+nix-update foot
+nix-update --version=skip foot.stimulusGenerator
