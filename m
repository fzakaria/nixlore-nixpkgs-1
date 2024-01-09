From: "Zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crust: init at 0.6
Date: Tue, 09 Jan 2024 09:11:17 +0000
Message-ID: <279769.patch.5241a5ea4149@nixpkgs.nixlore.dev>
In-Reply-To: <279769@nixpkgs.nixlore.dev>
References: <279769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279769/commits/5241a5ea4149fdd29de8b10c090f6baf0e6668c7
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/crust/default.nix     | 93 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  6 +++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/misc/crust/default.nix

diff --git a/pkgs/misc/crust/default.nix b/pkgs/misc/crust/default.nix
new file mode 100644
index 000000000000..353fa866cd84
--- /dev/null
+++ b/pkgs/misc/crust/default.nix
@@ -0,0 +1,93 @@
+{ lib
+, fetchurl
+, fetchFromGitHub
+, stdenv
+, pkgsCross
+, flex
+, bison
+, swig
+, buildPackages
+}:
+let
+  buildCrustFirmware = lib.makeOverridable (
+    { filesToInstall ? [ "build/scp/scp.bin" ]
+    , installDir ? "$out"
+    , defconfig
+    , extraConfig ? ""
+    , extraPatches ? [ ]
+    , extraMakeFlags ? [ ]
+    , extraMeta ? { }
+    , ...
+    } @ args:
+
+    stdenv.mkDerivation (rec {
+      pname = "crust-scp-${defconfig}";
+      version = "0.6";
+
+      src = fetchFromGitHub {
+        owner = "crust-firmware";
+        repo = "crust";
+        rev = "refs/tags/v${version}";
+        hash = "sha256-zalBVP9rI81XshcurxmvoCwkdlX3gMw5xuTVLOIymK4=";
+      };
+
+      depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+      nativeBuildInputs = [ flex bison swig pkgsCross.or1k.stdenv.cc ];
+
+      patches = [
+      ] ++ extraPatches;
+
+      passAsFile = [ "extraConfig" ];
+
+      configurePhase = ''
+        runHook preConfigure
+        make ${defconfig}
+        cat $extraConfigPath >> .config
+        runHook postConfigure
+      '';
+
+      makeFlags = [
+        "HOST_COMPILE="
+        "CROSS_COMPILE=or1k-elf-"
+      ] ++ extraMakeFlags;
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p ${installDir}
+        cp ${lib.concatStringsSep " " filesToInstall} ${installDir}
+        runHook postInstall
+      '';
+
+      hardeningDisable = [ "all" ];
+      dontStrip = true;
+
+      enableParallelBuilding = true;
+
+      meta = with lib; {
+        homepage = "https://github.com/crust-firmware/crust";
+        description = "SCP (power management) firmware for sunxi SoCs";
+        license = [ licenses.bsd3 licenses.gpl2Only ];
+        platforms = platforms.linux;
+        maintainers = with maintainers; [ zaldnoay ];
+      } // extraMeta;
+    } // builtins.removeAttrs args [ "extraMeta" ])
+  );
+in
+{
+  inherit buildCrustFirmware;
+
+  crustFirmwareOrangePi3LTS = buildCrustFirmware {
+    extraPatches = [
+      (fetchurl {
+        url = "https://raw.githubusercontent.com/armbian/build/fd06307ebae7cc170f072f71687adbb65d707953/patch/crust/add-defconfig-for-orangepi-3-lts.patch";
+        sha256 = "11dzphqzf8547fp35dj9n5zj55cqqbn7dzba6ybkrgkm0r66imx2";
+      })
+    ];
+    defconfig = "orangepi_3_lts_defconfig";
+  };
+
+  crustFirmwareOlimexA64Teres1 = buildCrustFirmware {
+    defconfig = "teres_i_defconfig";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31b97fc21e1c..9ccaa919133f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -580,6 +580,12 @@ with pkgs;
 
   crow-translate = libsForQt5.callPackage ../applications/misc/crow-translate { };
 
+  inherit (callPackage ../misc/crust { })
+    buildCrustFirmware
+    crustFirmwareOrangePi3LTS
+    crustFirmwareOlimexA64Teres1
+  ;
+
   dae = callPackage ../tools/networking/dae { };
 
   darling = callPackage ../applications/emulators/darling { };
