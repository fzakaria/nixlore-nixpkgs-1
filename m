From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] vrcadvert: use nix-update-script
Date: Thu, 13 Mar 2025 03:19:32 +0000
Message-ID: <389421.patch.bf4cb7919ea7@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/bf4cb7919ea7c407917e2d0141bf4a80e614f9e0
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcadvert/package.nix | 3 ++-
 pkgs/by-name/vr/vrcadvert/update.sh   | 8 --------
 2 files changed, 2 insertions(+), 9 deletions(-)
 delete mode 100755 pkgs/by-name/vr/vrcadvert/update.sh

diff --git a/pkgs/by-name/vr/vrcadvert/package.nix b/pkgs/by-name/vr/vrcadvert/package.nix
index 95b9ac8b99d6..90d9f0bf2ba4 100644
--- a/pkgs/by-name/vr/vrcadvert/package.nix
+++ b/pkgs/by-name/vr/vrcadvert/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   lib,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildDotnetModule rec {
@@ -38,7 +39,7 @@ buildDotnetModule rec {
   ];
   versionCheckProgram = "${placeholder "out"}/bin/VrcAdvert";
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Advertise your OSC app through OSCQuery";
diff --git a/pkgs/by-name/vr/vrcadvert/update.sh b/pkgs/by-name/vr/vrcadvert/update.sh
deleted file mode 100755
index 874b5bb8e525..000000000000
--- a/pkgs/by-name/vr/vrcadvert/update.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p bash nix nix-update git cacert
-set -eo pipefail
-
-prev_version=$(nix eval --raw -f. vrcadvert.version)
-nix-update vrcadvert
-[[ $(nix eval --raw -f. vrcadvert.version) == "$prev_version" ]] ||
-  $(nix-build . -A vrcadvert.fetch-deps --no-out-link)
