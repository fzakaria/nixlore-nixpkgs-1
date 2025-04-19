From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] barebox: drop
Date: Sat, 19 Apr 2025 00:25:15 +0000
Message-ID: <399894.patch.0a94677daada@nixpkgs.nixlore.dev>
In-Reply-To: <399894@nixpkgs.nixlore.dev>
References: <399894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399894/commits/0a94677daadaa0a712a5a001c4578d5a094e1e9c
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/barebox/default.nix   | 105 --------------------------------
 pkgs/top-level/aliases.nix      |   2 +
 pkgs/top-level/all-packages.nix |   6 --
 3 files changed, 2 insertions(+), 111 deletions(-)
 delete mode 100644 pkgs/misc/barebox/default.nix

diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
deleted file mode 100644
index f6bb7caa15f1..000000000000
--- a/pkgs/misc/barebox/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  bison,
-  dtc,
-  flex,
-  libusb1,
-  lzop,
-  openssl,
-  pkg-config,
-  buildPackages,
-}:
-
-let
-  buildBarebox =
-    {
-      filesToInstall,
-      installDir ? "$out",
-      defconfig,
-      extraMeta ? { },
-      ...
-    }@args:
-    stdenv.mkDerivation rec {
-      pname = "barebox-${defconfig}";
-
-      version = "2020.12.0";
-
-      src = fetchurl {
-        url = "https://www.barebox.org/download/barebox-${version}.tar.bz2";
-        sha256 = "06vsd95ihaa2nywpqy6k0c7xwk2pzws4yvbp328yd2pfiigachrv";
-      };
-
-      postPatch = ''
-        patchShebangs scripts
-      '';
-
-      nativeBuildInputs = [
-        bison
-        dtc
-        flex
-        openssl
-        libusb1
-        lzop
-        pkg-config
-      ];
-      depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-      hardeningDisable = [ "all" ];
-
-      makeFlags = [
-        "DTC=dtc"
-        "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-      ];
-
-      configurePhase = ''
-        runHook preConfigure
-
-        make ${defconfig}
-
-        runHook postConfigure
-      '';
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p ${installDir}
-        cp ${lib.concatStringsSep " " filesToInstall} ${installDir}
-
-        runHook postInstall
-      '';
-
-      enableParallelBuilding = true;
-
-      dontStrip = true;
-
-      meta =
-        with lib;
-        {
-          homepage = "https://www.barebox.org";
-          description = "Swiss Army Knive for bare metal";
-          license = licenses.gpl2Only;
-          maintainers = with maintainers; [ emantor ];
-        }
-        // extraMeta;
-    }
-    // removeAttrs args [ "extraMeta" ];
-
-in
-{
-  inherit buildBarebox;
-
-  bareboxTools = buildBarebox {
-    defconfig = "hosttools_defconfig";
-    installDir = "$out/bin";
-    extraMeta.platforms = lib.platforms.linux;
-    filesToInstall = [
-      "scripts/bareboximd"
-      "scripts/imx/imx-usb-loader"
-      "scripts/omap4_usbboot"
-      "scripts/omap3-usb-loader"
-      "scripts/kwboot"
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d51560f76366..1c32732eb0d2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -325,6 +325,7 @@ mapAliases {
   baget = throw "'baget' has been removed due to being unmaintained";
   bashInteractive_5 = throw "'bashInteractive_5' has been renamed to/replaced by 'bashInteractive'"; # Converted to throw 2024-10-17
   bash_5 = throw "'bash_5' has been renamed to/replaced by 'bash'"; # Converted to throw 2024-10-17
+  bareboxTools = throw "bareboxTools has been removed due to lack of interest in maintaining it in nixpkgs"; # Added 2025-04-19
   BeatSaberModManager = beatsabermodmanager; # Added 2024-06-12
   beam_nox = throw "beam_nox has been removed in favor of beam_minimal or beamMinimalPackages"; # Added 2025-04-01
   beatsabermodmanager = throw "'beatsabermodmanager' has been removed due to lack of upstream maintainenance. Consider using 'bs-manager' instead"; # Added 2025-03-18
@@ -358,6 +359,7 @@ mapAliases {
 
   budgie = throw "The `budgie` scope has been removed and all packages moved to the top-level"; # Added 2024-07-14
   budgiePlugins = throw "The `budgiePlugins` scope has been removed and all packages moved to the top-level"; # Added 2024-07-14
+  buildBarebox = throw "buildBarebox has been removed due to lack of interest in maintaining it in nixpkgs"; # Added 2025-04-19
   buildGo122Module = throw "Go 1.22 is end-of-life, and 'buildGo122Module' has been removed. Please use a newer builder version."; # Added 2025-03-28
   buildGoPackage = throw "`buildGoPackage` has been deprecated and removed, see the Go section in the nixpkgs manual for details"; # Added 2024-11-18
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b811f4842f5d..d928e6b2dad8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13290,12 +13290,6 @@ with pkgs;
     ubootWandboard
     ;
 
-  # Upstream Barebox:
-  inherit (callPackage ../misc/barebox { })
-    buildBarebox
-    bareboxTools
-    ;
-
   eudev = callPackage ../by-name/eu/eudev/package.nix {
     util-linux = util-linuxMinimal;
   };
