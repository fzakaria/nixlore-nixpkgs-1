From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ncdu: add updateScript
Date: Tue, 27 May 2025 12:20:34 +0000
Message-ID: <411372.patch.e9350edebf89@nixpkgs.nixlore.dev>
In-Reply-To: <411372@nixpkgs.nixlore.dev>
References: <411372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411372/commits/e9350edebf89cea7145a67cbed3b25faf8c49b59
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
