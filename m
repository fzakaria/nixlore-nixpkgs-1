From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] kryptor: use nix-update-script
Date: Tue, 11 Mar 2025 14:37:42 +0000
Message-ID: <388989.patch.b24cb720ddcb@nixpkgs.nixlore.dev>
In-Reply-To: <388989@nixpkgs.nixlore.dev>
References: <388989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388989/commits/b24cb720ddcbd5395e7af1ec00dda4eda299c809
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kryptor/package.nix | 3 ++-
 pkgs/by-name/kr/kryptor/update.sh   | 6 ------
 2 files changed, 2 insertions(+), 7 deletions(-)
 delete mode 100755 pkgs/by-name/kr/kryptor/update.sh

diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index bcfeffc3a0d8..f1b548ca0fb4 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   dotnetCorePackages,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildDotnetModule rec {
@@ -27,7 +28,7 @@ buildDotnetModule rec {
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru = {
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/kr/kryptor/update.sh b/pkgs/by-name/kr/kryptor/update.sh
deleted file mode 100755
index 1e6e7d7646de..000000000000
--- a/pkgs/by-name/kr/kryptor/update.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p bash nix nix-update git cacert
-set -euo pipefail
-
-nix-update kryptor
-$(nix-build . -A kryptor.fetch-deps --no-out-link)
