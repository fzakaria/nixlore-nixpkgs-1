From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] arm-trusted-firmware: add openssl to nativeBuildInputs
Date: Fri, 06 Dec 2024 02:58:02 +0000
Message-ID: <362293.patch.1fa312e6f83f@nixpkgs.nixlore.dev>
In-Reply-To: <362293@nixpkgs.nixlore.dev>
References: <362293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362293/commits/1fa312e6f83fdf1ec4a5928ebcdcdd39bfbd1449
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for the `fiptool` make target for arm-trusted-firmware to be built.
---
 pkgs/misc/arm-trusted-firmware/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 91ce88ed2f5c..33df1d76b0e6 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -46,8 +46,12 @@ let
 
     depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-    # For Cortex-M0 firmware in RK3399
-    nativeBuildInputs = [ pkgsCross.arm-embedded.stdenv.cc ];
+    nativeBuildInputs = [
+      # For Cortex-M0 firmware in RK3399
+      pkgsCross.arm-embedded.stdenv.cc
+      # For fiptool
+      openssl
+    ];
 
     buildInputs = [ openssl ];
 
