From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildUBOOT: allows extraConfig override exist defconfig
Date: Sat, 08 Feb 2025 07:58:08 +0000
Message-ID: <380290.patch.4cd9a84a9f24@nixpkgs.nixlore.dev>
In-Reply-To: <380290@nixpkgs.nixlore.dev>
References: <380290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380290/commits/4cd9a84a9f24b46aa4ec82198a5a38b2c9f2ceed
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 7de987053784..c88250f965f3 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -108,9 +108,9 @@ let
     configurePhase = ''
       runHook preConfigure
 
-      make ${defconfig}
+      { echo "";cat $extraConfigPath; } >> ./configs/${defconfig}
 
-      cat $extraConfigPath >> .config
+      make ${defconfig}
 
       runHook postConfigure
     '';
