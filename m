From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nextcloud31Packages.apps.recognize: cleanup, fix typos
Date: Fri, 07 Mar 2025 16:57:34 +0000
Message-ID: <387961.patch.b91fc4fbe57d@nixpkgs.nixlore.dev>
In-Reply-To: <387961@nixpkgs.nixlore.dev>
References: <387961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387961/commits/b91fc4fbe57d75c0ec0ff8bb321444c8413189a2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 2e0a45ca4dd2..98033fd875e4 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -9,7 +9,7 @@
   util-linux,
   ffmpeg,
 
-  # Current derivation only suports linux-x86_64 (contributions welcome, without libTensorflow builtin webassembly can be used)
+  # Current derivation only supports linux-x86_64 (contributions welcome, without libTensorflow builtin webassembly can be used)
   useLibTensorflow ? stdenv.isx86_64 && stdenv.isLinux,
 
   ncVersion,
@@ -37,9 +37,8 @@ let
   currentVersionInfo = latestVersionForNc.${ncVersion};
 in
 stdenv.mkDerivation rec {
-
   pname = "nextcloud-app-recognize";
-  version = currentVersionInfo.version;
+  inherit (currentVersionInfo) version;
 
   srcs =
     [
@@ -77,9 +76,9 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     # Make it clear we are not reading the node in settings
-    sed -i "/'node_binary'/s:'""':'Nix Controled':" recognize/lib/Service/SettingsService.php
+    sed -i "/'node_binary'/s:'""':'Nix Controlled':" recognize/lib/Service/SettingsService.php
 
-    # Replace all occurences of node (and check that we actually remved them all)
+    # Replace all occurrences of node (and check that we actually removed them all)
     test "$(grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php | wc -l)" -gt 0
     substituteInPlace recognize/lib/**/*.php \
       --replace-quiet "\$this->settingsService->getSetting('node_binary')" "'${lib.getExe nodejs}'" \
