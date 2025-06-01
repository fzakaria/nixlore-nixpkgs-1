From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ncdu: add updateScript
Date: Sun, 01 Jun 2025 01:23:52 +0000
Message-ID: <412795.patch.12659d6f2a78@nixpkgs.nixlore.dev>
In-Reply-To: <412795@nixpkgs.nixlore.dev>
References: <412795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412795/commits/12659d6f2a78a46c7b1c6a42e83064935fb3b799
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e9350edebf89cea7145a67cbed3b25faf8c49b59)
---
 pkgs/by-name/nc/ncdu/package.nix | 2 ++
 pkgs/by-name/nc/ncdu/update.sh   | 5 +++++
 2 files changed, 7 insertions(+)
 create mode 100755 pkgs/by-name/nc/ncdu/update.sh

diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
index fd13387c8f12..cce5d30e5cc1 100644
--- a/pkgs/by-name/nc/ncdu/package.nix
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://dev.yorhel.nl/ncdu";
     description = "Disk usage analyzer with an ncurses interface";
diff --git a/pkgs/by-name/nc/ncdu/update.sh b/pkgs/by-name/nc/ncdu/update.sh
new file mode 100755
index 000000000000..430c83649ac3
--- /dev/null
+++ b/pkgs/by-name/nc/ncdu/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts coreutils gnused nix-update
+
+version=$(list-git-tags --url=https://g.blicky.net/ncdu.git | tail -1 | sed 's/^v//')
+nix-update --version="$version" ncdu
