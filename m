From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mfcl3730cdnlpr: init at 1.0.2-0
Date: Tue, 29 Apr 2025 21:19:36 +0000
Message-ID: <402915.patch.16c9b38147e2@nixpkgs.nixlore.dev>
In-Reply-To: <402915@nixpkgs.nixlore.dev>
References: <402915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402915/commits/16c9b38147e21ddfa5a2128a289ff6a4eec2981c
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfcl3730cdnlpr/package.nix | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/mf/mfcl3730cdnlpr/package.nix

diff --git a/pkgs/by-name/mf/mfcl3730cdnlpr/package.nix b/pkgs/by-name/mf/mfcl3730cdnlpr/package.nix
new file mode 100644
index 000000000000..371dcd19bdb5
--- /dev/null
+++ b/pkgs/by-name/mf/mfcl3730cdnlpr/package.nix
@@ -0,0 +1,65 @@
+{
+  coreutils,
+  dpkg,
+  fetchurl,
+  ghostscript,
+  gnugrep,
+  gnused,
+  lib,
+  makeWrapper,
+  perl,
+  pkgsi686Linux,
+  which,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation rec {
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
+      dir="$out/opt/brother/Printers/${model}"
+      substituteInPlace $dir/lpd/filter_${model} \
+        --replace /usr/bin/perl ${perl}/bin/perl \
+        --replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$dir\"; #" \
+        --replace "PRINTER =~" "PRINTER = \"${model}\"; #"
+      wrapProgram $dir/lpd/filter_${model} \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            ghostscript
+            gnugrep
+            gnused
+            which
+          ]
+        }
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      $dir/lpd/br${model}filter
+  '';
+
+  meta = with lib; {
+    description = "Brother MFC-L3730CDN LPR printer driver";
+    homepage = "https://www.brother.com/";
+    license = licenses.unfree;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with maintainers; [ SchweGELBin ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
