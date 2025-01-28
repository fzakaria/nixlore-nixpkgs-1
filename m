From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vmware-horizon-client: add replacement/rebranding warning and drop update script
Date: Tue, 28 Jan 2025 13:16:10 +0000
Message-ID: <377554.patch.65569dc14b62@nixpkgs.nixlore.dev>
In-Reply-To: <377554@nixpkgs.nixlore.dev>
References: <377554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377554/commits/65569dc14b628145c96d6136a71902c7f23dfc3b
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script doesn't work and fixing it results in what you'd probably call the
first actual omnissa-horizon-client build. Things have been rebranded and programs
have been renamed.
---
 .../remote/vmware-horizon-client/default.nix  |  3 +--
 .../remote/vmware-horizon-client/update.sh    | 27 -------------------
 2 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100755 pkgs/applications/networking/remote/vmware-horizon-client/update.sh

diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
index 95c41b763900..088c5f6ced4a 100644
--- a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
+++ b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
@@ -126,6 +126,7 @@ let
   };
 
 in
+builtins.trace "`vmware-horizon-client` is being replaced with `omnissa-horizon-client`"
 stdenv.mkDerivation {
   pname = "vmware-horizon-client";
   inherit version;
@@ -146,8 +147,6 @@ stdenv.mkDerivation {
 
   unwrapped = vmwareHorizonClientFiles;
 
-  passthru.updateScript = ./update.sh;
-
   meta = with lib; {
     inherit mainProgram;
     description = "Allows you to connect to your VMware Horizon virtual desktop";
diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/update.sh b/pkgs/applications/networking/remote/vmware-horizon-client/update.sh
deleted file mode 100755
index cbac1ab73fa9..000000000000
--- a/pkgs/applications/networking/remote/vmware-horizon-client/update.sh
+++ /dev/null
@@ -1,27 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -p curl -p jq -p common-updater-scripts -i bash
-set -e
-
-entryPointURL='https://customerconnect.omnissa.com/channel/public/api/v1.0/products/getRelatedDLGList?locale=en_US&category=desktop_end_user_computing&product=vmware_horizon_clients&version=horizon_8&dlgType=PRODUCT_BINARY'
-
-function getTarballMetaUrl {
-    curl "$entryPointURL" | jq -r '
-        .dlgEditionsLists | .[] | select(.name | contains("Client for Linux")) |
-        .dlgList | .[] | select(.name | contains("tarball version")) |
-        @uri "https://customerconnect.omnissa.com/channel/public/api/v1.0/dlg/details?locale=en_US&downloadGroup=\(.code)&productId=\(.productId)&rPId=\(.releasePackageId)"
-    '
-}
-
-meta="$( curl "$(getTarballMetaUrl)" | jq ".downloadFiles | .[]" )"
-
-ver="$( echo "$meta" | jq -r .version )"
-url="$( echo "$meta" | jq -r .thirdPartyDownloadUrl )"
-sum="$( echo "$meta" | jq -r .sha256checksum )"
-
-echo
-echo "version: $ver"
-echo "tar url: $url"
-echo " sha256: $sum"
-
-cd "$(dirname "$0")/../../../../.."
-update-source-version vmware-horizon-client.unwrapped "$ver" "$sum" "$url"
