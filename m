From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] barebox: undrop package
Date: Sun, 15 Jun 2025 15:20:35 +0000
Message-ID: <416994.patch.645e76c0aaaf@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994/commits/645e76c0aaafd4d6f967c30d39429110cded43e2
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0a94677daadaa0a712a5a001c4578d5a094e1e9c.
---
 pkgs/misc/barebox/default.nix   | 105 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |   6 ++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/misc/barebox/default.nix

diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
new file mode 100644
index 000000000000..f6bb7caa15f1
--- /dev/null
+++ b/pkgs/misc/barebox/default.nix
@@ -0,0 +1,105 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  bison,
+  dtc,
+  flex,
+  libusb1,
+  lzop,
+  openssl,
+  pkg-config,
+  buildPackages,
+}:
+
+let
+  buildBarebox =
+    {
+      filesToInstall,
+      installDir ? "$out",
+      defconfig,
+      extraMeta ? { },
+      ...
+    }@args:
+    stdenv.mkDerivation rec {
+      pname = "barebox-${defconfig}";
+
+      version = "2020.12.0";
+
+      src = fetchurl {
+        url = "https://www.barebox.org/download/barebox-${version}.tar.bz2";
+        sha256 = "06vsd95ihaa2nywpqy6k0c7xwk2pzws4yvbp328yd2pfiigachrv";
+      };
+
+      postPatch = ''
+        patchShebangs scripts
+      '';
+
+      nativeBuildInputs = [
+        bison
+        dtc
+        flex
+        openssl
+        libusb1
+        lzop
+        pkg-config
+      ];
+      depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+      hardeningDisable = [ "all" ];
+
+      makeFlags = [
+        "DTC=dtc"
+        "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+      ];
+
+      configurePhase = ''
+        runHook preConfigure
+
+        make ${defconfig}
+
+        runHook postConfigure
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p ${installDir}
+        cp ${lib.concatStringsSep " " filesToInstall} ${installDir}
+
+        runHook postInstall
+      '';
+
+      enableParallelBuilding = true;
+
+      dontStrip = true;
+
+      meta =
+        with lib;
+        {
+          homepage = "https://www.barebox.org";
+          description = "Swiss Army Knive for bare metal";
+          license = licenses.gpl2Only;
+          maintainers = with maintainers; [ emantor ];
+        }
+        // extraMeta;
+    }
+    // removeAttrs args [ "extraMeta" ];
+
+in
+{
+  inherit buildBarebox;
+
+  bareboxTools = buildBarebox {
+    defconfig = "hosttools_defconfig";
+    installDir = "$out/bin";
+    extraMeta.platforms = lib.platforms.linux;
+    filesToInstall = [
+      "scripts/bareboximd"
+      "scripts/imx/imx-usb-loader"
+      "scripts/omap4_usbboot"
+      "scripts/omap3-usb-loader"
+      "scripts/kwboot"
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4bb26534613f..d9130b53a7e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8243,6 +8243,12 @@ with pkgs;
     ubootWandboard
     ;
 
+  # Upstream Barebox:
+  inherit (callPackage ../misc/barebox { })
+    buildBarebox
+    bareboxTools
+    ;
+
   usbrelay = callPackage ../os-specific/linux/usbrelay { };
   usbrelayd = callPackage ../os-specific/linux/usbrelay/daemon.nix { };
 
