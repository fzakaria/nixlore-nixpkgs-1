From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Mon, 30 Dec 2024 09:25:28 +0000
Message-ID: <357608.c2565231155@nixpkgs.nixlore.dev>
In-Reply-To: <357608@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#issuecomment-2565231155
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds for me. Some suggestions:
```diff
diff --git a/pkgs/by-name/ip/ipbus-uhal/package.nix b/pkgs/by-name/ip/ipbus-uhal/package.nix
index 8fc83623ebf6..57e920610b75 100644
--- a/pkgs/by-name/ip/ipbus-uhal/package.nix
+++ b/pkgs/by-name/ip/ipbus-uhal/package.nix
@@ -34,23 +34,22 @@ stdenv.mkDerivation (finalAttrs: {
     python3.pkgs.distutils
     python3.pkgs.pybind11
   ];
-  configurePhase = ''
-    patchShebangs  uhal/config/install.sh
-    patchShebangs uhal/tests/setup.sh
-    patchShebangs scripts/doxygen/api_uhal.sh
-    patchShebangs config/progress.sh
-    patchShebangs config/Makefile.macros
+  postPatch = ''
+    patchShebangs --build uhal/config/install.sh
+    patchShebangs --build uhal/tests/setup.sh
+    patchShebangs --build scripts/doxygen/api_uhal.sh
+    patchShebangs --build config/progress.sh
+    patchShebangs --build config/Makefile.macros
   '';
 
   enableParallelBuilding = true;
 
-  makeFlags = [ "Set=uhal" ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/include
-    make Set=uhal install prefix=$out/bin includedir=$out/include
-  '';
+  makeFlags = [
+    "Set=uhal"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "prefix=$out/bin"
+    "includedir=$out/include"
+  ];
 
   meta = {
     description = "Software which pairs with ipbus-firmware";
```
