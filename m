From: "Junior" <cjuniorfox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add drivers/brother/dcpt500w printer driver
Date: Tue, 25 Mar 2025 17:47:21 +0000
Message-ID: <393151.patch.7ff5721c78dd@nixpkgs.nixlore.dev>
In-Reply-To: <393151@nixpkgs.nixlore.dev>
References: <393151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393151/commits/7ff5721c78ddc8c0605a7e9c046519e8a239340b
X-GitHub-Login: cjuniorfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cups/drivers/brother/dcpt500w/default.nix | 127 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 2 files changed, 131 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/brother/dcpt500w/default.nix

diff --git a/pkgs/misc/cups/drivers/brother/dcpt500w/default.nix b/pkgs/misc/cups/drivers/brother/dcpt500w/default.nix
new file mode 100644
index 000000000000..a4d9e2c8a58d
--- /dev/null
+++ b/pkgs/misc/cups/drivers/brother/dcpt500w/default.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cups,
+  dpkg,
+  gnused,
+  makeWrapper,
+  ghostscript,
+  file,
+  a2ps,
+  coreutils,
+  gnugrep,
+  which,
+  gawk,
+}:
+
+let
+  version = "3.0.2-0";
+  model = "dcpt500w";
+in
+rec {
+  driver = stdenv.mkDerivation {
+    pname = "${model}-lpr";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://download.brother.com/welcome/dlf101956/dcpt500wlpr-${version}.i386.deb";
+      sha256 = "+BvDELptQVYRd2clmZYTFea0cDtfJ62Dh8qGIcOzDTg=";
+    };
+
+    nativeBuildInputs = [
+      dpkg
+      makeWrapper
+    ];
+    buildInputs = [
+      cups
+      ghostscript
+      a2ps
+      gawk
+    ];
+    unpackPhase = "dpkg-deb -x $src $out";
+
+    installPhase = ''
+      substituteInPlace $out/opt/brother/Printers/${model}/lpd/filter${model} \
+      --replace /opt "$out/opt"
+
+      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      $out/opt/brother/Printers/${model}/lpd/br${model}filter
+
+      mkdir -p $out/lib/cups/filter/
+      ln -s $out/opt/brother/Printers/${model}/lpd/filter${model} $out/lib/cups/filter/brother_lpdwrapper_${model}
+
+      wrapProgram $out/opt/brother/Printers/${model}/lpd/filter${model} \
+        --prefix PATH ":" ${
+          lib.makeBinPath [
+            gawk
+            ghostscript
+            a2ps
+            file
+            gnused
+            gnugrep
+            coreutils
+            which
+          ]
+        }
+    '';
+
+    meta = with lib; {
+      homepage = "http://www.brother.com/";
+      description = "Brother ${model} printer driver";
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      license = licenses.unfree;
+      platforms = platforms.linux;
+      downloadPage = "https://support.brother.com/g/b/downloadhowto.aspx?c=br&lang=pt&prod=dcpt500w_all&os=128&dlid=dlf101957_000&flang=4&type3=561";
+      maintainers = with maintainers; [ pshirshov ];
+    };
+  };
+
+  cupswrapper = stdenv.mkDerivation {
+    pname = "${model}-cupswrapper";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://download.brother.com/welcome/dlf101957/dcpt500wcupswrapper-${version}.i386.deb";
+      sha256 = "mOT3pxYOeL+VBoVAW8yMUsF30UzlMDp3mRkXu1jyEDg=";
+    };
+
+    nativeBuildInputs = [
+      dpkg
+      makeWrapper
+    ];
+    buildInputs = [
+      cups
+      ghostscript
+      a2ps
+      gawk
+    ];
+    unpackPhase = "dpkg-deb -x $src $out";
+
+    installPhase = ''
+      for f in $out/opt/brother/Printers/${model}/cupswrapper/cupswrapper${model}; do
+        wrapProgram $f --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            ghostscript
+            gnugrep
+            gnused
+          ]
+        }
+      done
+
+      mkdir -p $out/share/cups/model
+      ln -s $out/opt/brother/Printers/${model}/cupswrapper/brother_${model}_printer_en.ppd $out/share/cups/model/
+    '';
+
+    meta = with lib; {
+      homepage = "http://www.brother.com/";
+      description = "Brother ${model} printer CUPS wrapper driver";
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      license = licenses.unfree;
+      platforms = platforms.linux;
+      downloadPage = "https://support.brother.com/g/b/downloadhowto.aspx?c=br&lang=pt&prod=dcpt500w_all&os=128&dlid=dlf101957_000&flang=4&type3=561";
+      maintainers = with maintainers; [ pshirshov ];
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e40fe12a25a6..196393df5958 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17023,6 +17023,10 @@ with pkgs;
 
   dcp9020cdw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).cupswrapper;
 
+  dcpt500wlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcpt500w { }).driver;
+
+  dcpt500w-cupswrapper = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcpt500w { }).cupswrapper;
+
   cups-brother-hl1110 = pkgsi686Linux.callPackage ../misc/cups/drivers/hl1110 { };
 
   cups-brother-hl1210w = pkgsi686Linux.callPackage ../misc/cups/drivers/hl1210w { };
