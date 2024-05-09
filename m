From: "Rajas Paranjpe" <52586855+ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vevor-cups: init at 1.0.2
Date: Thu, 09 May 2024 04:57:01 +0000
Message-ID: <310274.patch.1694a9f19d89@nixpkgs.nixlore.dev>
In-Reply-To: <310274@nixpkgs.nixlore.dev>
References: <310274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310274/commits/1694a9f19d893c1fe8a84757240935cc8a46b511
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: xzfc <5121426+xzfc@users.noreply.github.com>
---
 maintainers/maintainer-list.nix        |  6 +++
 pkgs/by-name/ve/vevor-cups/package.nix | 54 ++++++++++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ve/vevor-cups/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0c5b8eb2e0b4..b48c244f167f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3582,6 +3582,12 @@
     githubId = 1118859;
     name = "Scott Worley";
   };
+  ChocolateLoverRaj = {
+    github = "ChocolateLoverRaj";
+    githubId = 52586855;
+    matrix = "@chocolateloverraj:matrix.org";
+    name = "Rajas Paranjpe";
+  };
   choochootrain = {
     email = "hurshal@imap.cc";
     github = "choochootrain";
diff --git a/pkgs/by-name/ve/vevor-cups/package.nix b/pkgs/by-name/ve/vevor-cups/package.nix
new file mode 100644
index 000000000000..6822d683fae4
--- /dev/null
+++ b/pkgs/by-name/ve/vevor-cups/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  autoPatchelfHook,
+  cups,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vevor-cups";
+  version = "1.0.2";
+
+  src = fetchurl {
+    url = "https://document.vevor.online/software/20221128/Vevor_Driver_Linux.run";
+    hash = "sha256-jUzRhIN8O+StcVsCb7La/xCsPWxdhJ0MJALurDRCaSg=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ cups ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tail +15 $src > Vevor_Driver_Ubuntu.tar.gz
+    tar zxf Vevor_Driver_Ubuntu.tar.gz
+
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/cups/filter/VevorPrinter/Filter
+    cp -rf Vevor_Driver_Ubuntu/VevorPrinter/Filter/rastertolabel $out/lib/cups/filter/VevorPrinter/Filter
+    mkdir -p $out/lib/cups/filter/VevorPrinter300/Filter
+    cp -rf Vevor_Driver_Ubuntu/VevorPrinter300/Filter/rastertolabel $out/lib/cups/filter/VevorPrinter300/Filter
+
+    mkdir -p $out/share/cups/model
+    cp Vevor_Driver_Ubuntu/VevorPrinter/PPDs/Vevor_Label_Printer.ppd $out/share/cups/model
+    cp Vevor_Driver_Ubuntu/VevorPrinter300/PPDs/Vevor_Label_Printer300.ppd $out/share/cups/model
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "CUPS Linux drivers for VEVOR thermal label printers";
+    downloadPage = "https://www.vevor.com/pages/download-center-label-printer";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ChocolateLoverRaj ];
+    license = licenses.unfree;
+  };
+}
