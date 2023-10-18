From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] uboot: add patch to fix bootstd behavior
Date: Wed, 18 Oct 2023 07:52:01 +0000
Message-ID: <261775.patch.834c89ae7b78@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775/commits/834c89ae7b781883dbe446b38e4f986098a2a093
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch enables the raspberry pi (and really any board using standard
boot without BOOTSTD_FULL) to boot properly when `boot_targets` only
specifies the uclass of the device to boot from (e.g. "mmc" rather than
"mmc0").

Signed-off-by: Richard Marko <srk@48.io>
---
 pkgs/misc/uboot/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 4c46c4d490a1..cd203e65de9d 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -61,6 +61,15 @@ let
         url = "https://patchwork.ozlabs.org/project/uboot/patch/20230504134255.8510-4-thomas.mittelstaedt@de.bosch.com/raw/";
         hash = "sha256-TBAA6J+NWQ/GHzNVE8HElruOWnkiy3LI5o0bG6YiepI=";
       })
+
+      # can be dropped after we update from 2023.10
+      # commit e824d0d0c219
+      # https://patchwork.ozlabs.org/project/uboot/patch/20230923205017.1754340-1-sjg@chromium.org/
+      (fetchpatch {
+        name = "bootstd-Scan-all-bootdevs-in-a-boot_targets-entry.patch";
+        url = "https://patchwork.ozlabs.org/project/uboot/patch/20230923205017.1754340-1-sjg@chromium.org/raw/";
+        hash = "sha256-WBVhWrcvc4sT2bHZ8dPlymmdAcDcmKsDwFBc4dANw1Q=";
+      })
     ] ++ extraPatches;
 
     postPatch = ''
