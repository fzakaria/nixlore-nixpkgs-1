From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mfcl3730cdncupswrapper: init at 1.0.2-0
Date: Tue, 29 Apr 2025 21:19:37 +0000
Message-ID: <402915.patch.971c438ac8ff@nixpkgs.nixlore.dev>
In-Reply-To: <402915@nixpkgs.nixlore.dev>
References: <402915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402915/commits/971c438ac8ff38a3dad9e7dac70281a110bc680f
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mf/mfcl3730cdncupswrapper/package.nix     | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/mf/mfcl3730cdncupswrapper/package.nix

diff --git a/pkgs/by-name/mf/mfcl3730cdncupswrapper/package.nix b/pkgs/by-name/mf/mfcl3730cdncupswrapper/package.nix
new file mode 100644
index 000000000000..a935783796a2
--- /dev/null
+++ b/pkgs/by-name/mf/mfcl3730cdncupswrapper/package.nix
@@ -0,0 +1,65 @@
+{
+  coreutils,
+  dpkg,
+  fetchurl,
+  gnugrep,
+  gnused,
+  lib,
+  makeWrapper,
+  mfcl3730cdnlpr,
+  perl,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  model = "mfcl3730cdn";
+  pname = "${model}lpr";
+  version = "1.0.2-0";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf103931/${model}pdrv-${version}.i386.deb";
+    sha256 = "1b3pyfl2w4aa9mpi56szi0mhd0qbw7fgmspbrmkywprgwcvvgdjm";
+  };
+
+  unpackPhase = "dpkg-deb -x $src $out";
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    basedir="${mfcl3730cdnlpr}/opt/brother/Printers/${model}"
+    dir="$out/opt/brother/Printers/${model}"
+    substituteInPlace $dir/cupswrapper/brother_lpdwrapper_${model} \
+      --replace /usr/bin/perl ${perl}/bin/perl \
+      --replace "basedir =~" "basedir = \"$basedir\"; #" \
+      --replace "PRINTER =~" "PRINTER = \"${model}\"; #"
+    wrapProgram $dir/cupswrapper/brother_lpdwrapper_${model} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          gnused
+        ]
+      }
+    mkdir -p $out/lib/cups/filter
+    mkdir -p $out/share/cups/model
+    ln $dir/cupswrapper/brother_lpdwrapper_${model} $out/lib/cups/filter
+    ln $dir/cupswrapper/brother_${model}_printer_en.ppd $out/share/cups/model
+  '';
+
+  meta = with lib; {
+    description = "Brother MFC-L3730CDN CUPS wrapper driver";
+    homepage = "https://www.brother.com/";
+    license = licenses.gpl2Plus;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with maintainers; [ SchweGELBin ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
