From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pcsx2: add update script
Date: Sat, 07 Jun 2025 14:52:26 +0000
Message-ID: <414762.patch.10ac6157edc2@nixpkgs.nixlore.dev>
In-Reply-To: <414762@nixpkgs.nixlore.dev>
References: <414762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414762/commits/10ac6157edc26aec5f947e0905023afe1287945c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/pc/pcsx2/package.nix |  1 +
 pkgs/by-name/pc/pcsx2/update.sh   | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100755 pkgs/by-name/pc/pcsx2/update.sh

diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index 6fe842cec275..f5d0e7449d40 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -128,6 +128,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit pcsx2_patches;
+    updateScript.command = [ ./update.sh ];
   };
 
   meta = {
diff --git a/pkgs/by-name/pc/pcsx2/update.sh b/pkgs/by-name/pc/pcsx2/update.sh
new file mode 100755
index 000000000000..0191e7dc8ada
--- /dev/null
+++ b/pkgs/by-name/pc/pcsx2/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix-update common-updater-scripts coreutils
+
+set -ex
+
+latestRev=`git ls-remote -b https://github.com/PCSX2/pcsx2_patches main | cut -f1`
+
+update-source-version pcsx2 \
+  --ignore-same-version \
+  --rev=$latestRev \
+  --source-key=pcsx2_patches
+nix-update --version=unstable pcsx2
