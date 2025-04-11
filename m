From: "Lunitur" <karlo.puselj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mfcl3730cdnlpr: init at 1.0.2-0
Date: Fri, 11 Apr 2025 18:13:51 +0000
Message-ID: <397977.patch.496f3f907696@nixpkgs.nixlore.dev>
In-Reply-To: <397977@nixpkgs.nixlore.dev>
References: <397977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397977/commits/496f3f90769639fc6a5968c752de360ec5edb0f9
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drivers/brother/mfcl3730cdn/default.nix   | 116 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/brother/mfcl3730cdn/default.nix

diff --git a/pkgs/misc/cups/drivers/brother/mfcl3730cdn/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3730cdn/default.nix
new file mode 100644
index 000000000000..ad9bc50b1a83
--- /dev/null
+++ b/pkgs/misc/cups/drivers/brother/mfcl3730cdn/default.nix
@@ -0,0 +1,116 @@
+{
+  pkgsi686Linux,
+  stdenv,
+  fetchurl,
+  dpkg,
+  makeWrapper,
+  coreutils,
+  ghostscript,
+  gnugrep,
+  gnused,
+  which,
+  perl,
+  lib,
+}:
+
+let
+  model = "mfcl3730cdn";
+  version = "1.0.2-0";
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf103931/${model}pdrv-${version}.i386.deb";
+    sha256 = "Vba3N+MvX+5nzevq+tzhC4MGK4hfmxJvTUoRLqjzd6w=";
+  };
+  reldir = "opt/brother/Printers/${model}/";
+
+in
+rec {
+  driver = pkgsi686Linux.stdenv.mkDerivation rec {
+    inherit src version;
+    name = "${model}drv-${version}";
+
+    nativeBuildInputs = [
+      dpkg
+      makeWrapper
+    ];
+
+    unpackPhase = "dpkg-deb -x $src $out";
+
+    installPhase = ''
+        dir="$out/${reldir}"
+        substituteInPlace $dir/lpd/filter_${model} \
+          --replace /usr/bin/perl ${perl}/bin/perl \
+          --replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$dir\"; #" \
+          --replace "PRINTER =~" "PRINTER = \"${model}\"; #"
+        wrapProgram $dir/lpd/filter_${model} \
+          --prefix PATH : ${
+            lib.makeBinPath [
+              coreutils
+              ghostscript
+              gnugrep
+              gnused
+              which
+            ]
+          }
+      # need to use i686 glibc here, these are 32bit proprietary binaries
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        $dir/lpd/br${model}filter
+    '';
+
+    meta = {
+      description = "Brother ${lib.strings.toUpper model} driver";
+      homepage = "http://www.brother.com/";
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      license = lib.licenses.unfree;
+      platforms = [
+        "x86_64-linux"
+        "i686-linux"
+      ];
+      maintainers = [ lib.maintainers.Lunitur ];
+    };
+  };
+
+  cupswrapper = stdenv.mkDerivation rec {
+    inherit version src;
+    name = "${model}cupswrapper-${version}";
+
+    nativeBuildInputs = [
+      dpkg
+      makeWrapper
+    ];
+
+    unpackPhase = "dpkg-deb -x $src $out";
+
+    installPhase = ''
+      basedir=${driver}/${reldir}
+      dir=$out/${reldir}
+      substituteInPlace $dir/cupswrapper/brother_lpdwrapper_${model} \
+        --replace /usr/bin/perl ${perl}/bin/perl \
+        --replace "basedir =~" "basedir = \"$basedir\"; #" \
+        --replace "PRINTER =~" "PRINTER = \"${model}\"; #"
+      wrapProgram $dir/cupswrapper/brother_lpdwrapper_${model} \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+            gnused
+          ]
+        }
+      mkdir -p $out/lib/cups/filter
+      mkdir -p $out/share/cups/model
+      ln $dir/cupswrapper/brother_lpdwrapper_${model} $out/lib/cups/filter
+      ln $dir/cupswrapper/brother_${model}_printer_en.ppd $out/share/cups/model
+    '';
+
+    meta = {
+      description = "Brother ${lib.strings.toUpper model} CUPS wrapper driver";
+      homepage = "http://www.brother.com/";
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      license = lib.licenses.gpl2Plus;
+      platforms = [
+        "x86_64-linux"
+        "i686-linux"
+      ];
+      maintainers = [ lib.maintainers.Lunitur ];
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 640febf51059..20554fad899c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19128,6 +19128,8 @@ with pkgs;
   mfcl3770cdwlpr = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw { }).driver;
   mfcl3770cdwcupswrapper = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw { }).cupswrapper;
 
+  mfcl3730cdnlpr = (callPackage ../misc/cups/drivers/brother/mfcl3730cdn { }).driver;
+
   samsung-unified-linux-driver_1_00_37 = callPackage ../misc/cups/drivers/samsung/1.00.37.nix { };
   samsung-unified-linux-driver_4_01_17 = callPackage ../misc/cups/drivers/samsung/4.01.17.nix { };
   samsung-unified-linux-driver = res.samsung-unified-linux-driver_4_01_17;
