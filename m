From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] ps3-disc-dumper: use nix-update-script
Date: Thu, 13 Mar 2025 03:19:24 +0000
Message-ID: <389421.patch.99227c9807cf@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/99227c9807cffd9d6b6df960850ac11fb8ba2f51
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3-disc-dumper/package.nix | 3 ++-
 pkgs/by-name/ps/ps3-disc-dumper/update.sh   | 8 --------
 2 files changed, 2 insertions(+), 9 deletions(-)
 delete mode 100755 pkgs/by-name/ps/ps3-disc-dumper/update.sh

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index d4560a3dded0..7d90e7ad1549 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -5,6 +5,7 @@
   zlib,
   openssl,
   dotnetCorePackages,
+  nix-update-script,
 }:
 
 buildDotnetModule rec {
@@ -37,7 +38,7 @@ buildDotnetModule rec {
     openssl
   ];
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Handy utility to make decrypted PS3 disc dumps";
diff --git a/pkgs/by-name/ps/ps3-disc-dumper/update.sh b/pkgs/by-name/ps/ps3-disc-dumper/update.sh
deleted file mode 100755
index 0ea59c5145c8..000000000000
--- a/pkgs/by-name/ps/ps3-disc-dumper/update.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p bash nix nix-update git cacert
-set -eo pipefail
-
-prev_version=$(nix eval --raw -f. ps3-disc-dumper.version)
-nix-update ps3-disc-dumper
-[[ $(nix eval --raw -f. ps3-disc-dumper.version) == "$prev_version" ]] ||
-  $(nix-build . -A ps3-disc-dumper.fetch-deps --no-out-link)
