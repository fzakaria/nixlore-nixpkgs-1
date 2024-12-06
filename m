From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] arm-trusted-firmware: make buildArmTrustedFirmware result overridable
Date: Fri, 06 Dec 2024 02:58:01 +0000
Message-ID: <362293.patch.25de9c9c7b38@nixpkgs.nixlore.dev>
In-Reply-To: <362293@nixpkgs.nixlore.dev>
References: <362293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362293/commits/25de9c9c7b3813c0806e7684d8827467b09e18a5
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for overriding function arguments to
buildArmTrustedFirmware.
---
 pkgs/misc/arm-trusted-firmware/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index f9d107f12ffa..91ce88ed2f5c 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -11,7 +11,7 @@
 }:
 
 let
-  buildArmTrustedFirmware = { filesToInstall
+  buildArmTrustedFirmware = lib.makeOverridable ({ filesToInstall
             , installDir ? "$out"
             , platform ? null
             , platformCanUseHDCPBlob ? false  # set this to true if the platform is able to use hdcp.bin
@@ -83,7 +83,7 @@ let
       license = [ licenses.bsd3 ] ++ lib.optionals (!deleteHDCPBlobBeforeBuild) [ licenses.unfreeRedistributable ];
       maintainers = with maintainers; [ lopsided98 ];
     } // extraMeta;
-  } // builtins.removeAttrs args [ "extraMeta" ]);
+  } // builtins.removeAttrs args [ "extraMeta" ]));
 
 in {
   inherit buildArmTrustedFirmware;
