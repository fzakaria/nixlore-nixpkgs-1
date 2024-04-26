From: "RobWalt" <robwalter96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] extend config to build all the tools provided in the repo
Date: Fri, 26 Apr 2024 13:01:20 +0000
Message-ID: <306971.patch.84a97d21ab96@nixpkgs.nixlore.dev>
In-Reply-To: <306971@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971/commits/84a97d21ab968b74892d331c26e6154fb1cb05c3
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/energyplus/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/en/energyplus/package.nix b/pkgs/by-name/en/energyplus/package.nix
index 79fecd484369..606780cc282a 100644
--- a/pkgs/by-name/en/energyplus/package.nix
+++ b/pkgs/by-name/en/energyplus/package.nix
@@ -5,6 +5,9 @@
   cmake,
   patchelf,
   python3,
+  gfortran,
+  libGL,
+  xorg,
 }:
 stdenv.mkDerivation rec {
   pname = "energyplus";
@@ -20,8 +23,25 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     python3
+    gfortran
   ];
 
+  buildInputs = [
+    libGL
+    xorg.libX11
+    xorg.libXrandr
+    xorg.libXinerama
+    xorg.libXcursor
+    xorg.libXi
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_FORTRAN=ON"
+    "-DBUILD_PACKAGE=ON"
+  ];
+
+  makeFlags = [ "package" ];
+
   postInstall = ''
     # binaries
     mkdir -p $out/bin
