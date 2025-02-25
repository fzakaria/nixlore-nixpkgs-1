From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gettext: make `archive.dir.tar` reproducible
Date: Tue, 25 Feb 2025 11:13:03 +0000
Message-ID: <384987.patch.06416f1cf0d4@nixpkgs.nixlore.dev>
In-Reply-To: <384987@nixpkgs.nixlore.dev>
References: <384987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384987/commits/06416f1cf0d4d650398bd9b5e0391991a4bdbaca
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #380856 by keeping the original timestamp from the .tar.gz and
explicitly setting file ownership
---
 pkgs/development/libraries/gettext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 9194e93449ed..c2ece509aed2 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -61,9 +61,9 @@ stdenv.mkDerivation rec {
       oldFilesDir=$(mktemp -d)
       for oldFile in "''${oldFiles[@]}"; do
         mkdir -p "$oldFilesDir/$(dirname "$oldFile")"
-        cp gettext-tools/gnulib-m4/extern-inline.m4 "$oldFilesDir/$oldFile"
+        cp -a gettext-tools/gnulib-m4/extern-inline.m4 "$oldFilesDir/$oldFile"
       done
-      tar uf gettext-tools/misc/archive.dir.tar -C "$oldFilesDir" "''${oldFiles[@]}"
+      tar uf gettext-tools/misc/archive.dir.tar --owner=0 --group=0 --numeric-owner -C "$oldFilesDir" "''${oldFiles[@]}"
 
       substituteAllInPlace gettext-runtime/src/gettext.sh.in
       substituteInPlace gettext-tools/projects/KDE/trigger --replace "/bin/pwd" pwd
