From: "iopq" <iop_jr@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray: make sure there's only one location asset folder
Date: Tue, 21 May 2024 14:13:43 +0000
Message-ID: <313411.patch.dd83689d6bfd@nixpkgs.nixlore.dev>
In-Reply-To: <313411@nixpkgs.nixlore.dev>
References: <313411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313411/commits/dd83689d6bfd5b469037e81dcf8f8257468d2248
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The executable doesn't handle multiple asset folders
---
 pkgs/tools/networking/xray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/xray/default.nix b/pkgs/tools/networking/xray/default.nix
index e2a07cf2d262..56803c3dc312 100644
--- a/pkgs/tools/networking/xray/default.nix
+++ b/pkgs/tools/networking/xray/default.nix
@@ -42,8 +42,8 @@ buildGoModule rec {
 
   postFixup = ''
     wrapProgram $out/bin/xray \
-      --suffix V2RAY_LOCATION_ASSET : $assetsDrv/share/v2ray \
-      --suffix XRAY_LOCATION_ASSET : $assetsDrv/share/v2ray
+      --set-default V2RAY_LOCATION_ASSET $assetsDrv/share/v2ray \
+      --set-default XRAY_LOCATION_ASSET $assetsDrv/share/v2ray
   '';
 
   passthru = {
