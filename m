From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] storcli: 7.2309.00 -> 7.2904.00
Date: Fri, 12 Apr 2024 19:53:46 +0000
Message-ID: <303694.patch.a0d914263c75@nixpkgs.nixlore.dev>
In-Reply-To: <303694@nixpkgs.nixlore.dev>
References: <303694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303694/commits/a0d914263c75f3d614a3e472bc13da3829aceca5
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.broadcom.com/docs-and-downloads/host-bus-adapters/host-bus-adapters-common-files/sas_sata_nvme_12g_p30/README_STORCLI_SAS3.5_P30.txt
---
 pkgs/by-name/st/storcli/package.nix | 61 +++++++++++++++++++++++++++++
 pkgs/tools/misc/storcli/default.nix | 52 ------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 61 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/st/storcli/package.nix
 delete mode 100644 pkgs/tools/misc/storcli/default.nix

diff --git a/pkgs/by-name/st/storcli/package.nix b/pkgs/by-name/st/storcli/package.nix
new file mode 100644
index 000000000000..bb1e92247663
--- /dev/null
+++ b/pkgs/by-name/st/storcli/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenvNoCC
+, fetchzip
+, rpmextract
+, testers
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "storcli";
+  version = "7.2904.00";
+  phase = "30";
+
+  src = fetchzip {
+    url = "https://docs.broadcom.com/docs-and-downloads/host-bus-adapters/host-bus-adapters-common-files/sas_sata_nvme_12g_p${finalAttrs.phase}/STORCLI_SAS3.5_P${finalAttrs.phase}.zip";
+    hash = "sha256-VfK71eiDonzWdR6g5zkXgRRi25vwoI4DDL6xy3zsfak=";
+  };
+
+  nativeBuildInputs = [ rpmextract ];
+
+  unpackPhase = let
+    inherit (stdenvNoCC.hostPlatform) system;
+    platforms = {
+      x86_64-linux = "Linux";
+      aarch64-linux = "ARM/Linux";
+    };
+    platform = platforms.${system} or (throw "unsupported system: ${system}");
+  in ''
+    rpmextract $src/univ_viva_cli_rel/Unified_storcli_all_os/${platform}/storcli-00${finalAttrs.version}00.0000-1.*.rpm
+  '';
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    install -D ./opt/MegaRAID/storcli/storcli64 $out/bin/storcli64
+    ln -s storcli64 $out/bin/storcli
+  '';
+
+  # Not needed because the binary is statically linked
+  dontFixup = true;
+
+  passthru.tests = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "${finalAttrs.meta.mainProgram} -v";
+    version = "00${finalAttrs.version}00.0000";
+  };
+
+  meta = with lib; {
+    # Unfortunately there is no better page for this.
+    # Filter for downloads, set 100 items per page. Sort by newest does not work.
+    # Then search manually for the latest version.
+    homepage = "https://www.broadcom.com/support/download-search?pg=&pf=Host+Bus+Adapters&pn=&pa=&po=&dk=storcli&pl=&l=false";
+    description = "Storage Command Line Tool";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ panicgh ];
+    mainProgram = "storcli";
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
+})
diff --git a/pkgs/tools/misc/storcli/default.nix b/pkgs/tools/misc/storcli/default.nix
deleted file mode 100644
index e5f01b6926c2..000000000000
--- a/pkgs/tools/misc/storcli/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchzip
-, rpmextract
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "storcli";
-  version = "7.2309.00";
-
-  src = fetchzip {
-    url = "https://docs.broadcom.com/docs-and-downloads/raid-controllers/raid-controllers-common-files/Unified_storcli_all_os_${version}00.0000.zip";
-    sha256 = "sha256-n2MzT2LHLHWMWhshWXJ/Q28w9EnLrW6t7hLNveltxLo=";
-  };
-
-  nativeBuildInputs = [ rpmextract ];
-
-  unpackPhase = let
-    inherit (stdenvNoCC.hostPlatform) system;
-    platforms = {
-      x86_64-linux = "Linux";
-      aarch64-linux = "ARM/Linux";
-    };
-    platform = platforms.${system} or (throw "unsupported system: ${system}");
-  in ''
-    rpmextract $src/${platform}/storcli-00${version}00.0000-1.*.rpm
-  '';
-
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    install -D ./opt/MegaRAID/storcli/storcli64 $out/bin/storcli64
-    ln -s storcli64 $out/bin/storcli
-  '';
-
-  # Not needed because the binary is statically linked
-  dontFixup = true;
-
-  meta = with lib; {
-    # Unfortunately there is no better page for this.
-    # Filter for downloads, set 100 items per page. Sort by newest does not work.
-    # Then search manually for the latest version.
-    homepage = "https://www.broadcom.com/site-search?q=storcli";
-    description = "Storage Command Line Tool";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ panicgh ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88470c6c005c..817dc5e941b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13297,8 +13297,6 @@ with pkgs;
 
   stm32loader = with python3Packages; toPythonApplication stm32loader;
 
-  storcli = callPackage ../tools/misc/storcli { };
-
   stremio = qt5.callPackage ../applications/video/stremio { };
 
   sunwait = callPackage ../applications/misc/sunwait { };
