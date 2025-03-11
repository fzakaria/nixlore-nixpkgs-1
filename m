From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] tone: use nix-update-script
Date: Tue, 11 Mar 2025 14:37:43 +0000
Message-ID: <388989.patch.6ef639ae0d4e@nixpkgs.nixlore.dev>
In-Reply-To: <388989@nixpkgs.nixlore.dev>
References: <388989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388989/commits/6ef639ae0d4efde2735ad165d6fbc6db4c784ae3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tone/package.nix | 3 ++-
 pkgs/by-name/to/tone/update.sh   | 8 --------
 2 files changed, 2 insertions(+), 9 deletions(-)
 delete mode 100755 pkgs/by-name/to/tone/update.sh

diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
index a85045ebb079..55171d5b7dc9 100644
--- a/pkgs/by-name/to/tone/package.nix
+++ b/pkgs/by-name/to/tone/package.nix
@@ -5,6 +5,7 @@
   ffmpeg-full,
   dotnetCorePackages,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildDotnetModule rec {
@@ -33,7 +34,7 @@ buildDotnetModule rec {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/sandreas/tone";
diff --git a/pkgs/by-name/to/tone/update.sh b/pkgs/by-name/to/tone/update.sh
deleted file mode 100755
index 1063f97cffb9..000000000000
--- a/pkgs/by-name/to/tone/update.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p bash nix nix-update git cacert
-set -eo pipefail
-
-prev_version=$(nix eval --raw -f. tone.version)
-nix-update tone
-[[ $(nix eval --raw -f. tone.version) == "$prev_version" ]] ||
-  "$(nix-build . -A tone.fetch-deps --no-out-link)"
