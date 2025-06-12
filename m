From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacparser: add pythonmodule
Date: Thu, 12 Jun 2025 16:44:28 +0000
Message-ID: <416191.patch.0897c06faa13@nixpkgs.nixlore.dev>
In-Reply-To: <416191@nixpkgs.nixlore.dev>
References: <416191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416191/commits/0897c06faa1380749ab558c725434cb7327ed4a0
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacparser/package.nix | 55 +++++++++++++++++++++++----
 pkgs/top-level/python-packages.nix    |  8 ++++
 2 files changed, 56 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pa/pacparser/package.nix b/pkgs/by-name/pa/pacparser/package.nix
index 378a81b02dcf..80cd4eb1a72c 100644
--- a/pkgs/by-name/pa/pacparser/package.nix
+++ b/pkgs/by-name/pa/pacparser/package.nix
@@ -2,8 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bash,
+  pacparser,
+
+  enablePython ? false,
+  python ? null,
+  pythonPackages ? null,
 }:
 
+assert enablePython -> pythonPackages != null;
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "pacparser";
   version = "1.4.5";
@@ -22,18 +30,51 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-invalid-pointer-type.patch
   ];
 
-  makeFlags = [
-    "NO_INTERNET=1"
-    "PREFIX=${placeholder "out"}"
+  buildInputs = lib.optionals enablePython [
+    python
   ];
 
-  enableParallelBuilding = true;
+  nativeBuildInputs = lib.optionals enablePython (
+    with pythonPackages;
+    [
+      setuptools
+      wheel
+    ]
+  );
+
+  makeFlags =
+    [
+      "NO_INTERNET=1"
+      "PREFIX=${placeholder "out"}"
+    ]
+    ++ lib.optionals enablePython [
+      "pymod"
+    ];
+  # fix this https://github.com/manugarg/pacparser/issues/27
+  preBuild = "make $makeFlags -j1 pactester";
 
-  preConfigure = ''
-    patchShebangs tests/runtests.sh
-    cd src
+  installPhase = lib.optionalString enablePython ''
+    export NO_INTERNET=1 && make install-pymod
   '';
 
+  enableParallelBuilding = true;
+
+  preConfigure =
+    ''
+      patchShebangs tests/runtests.sh
+      cd src
+      substituteInPlace Makefile \
+      --replace-fail '/bin/bash' \
+      '${lib.getExe bash}' \
+      --replace-fail '$(DESTDIR)/' \
+      '${placeholder "out"}/${python.sitePackages}'
+    ''
+    + lib.optionalString enablePython ''
+      substituteInPlace pymod/setup.py \
+      --replace-fail 'version=pacparser_version()' \
+      'version="${finalAttrs.version}"'
+    '';
+
   hardeningDisable = [ "format" ];
 
   meta = {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 14cb710f929a..6c1262f0047c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10908,6 +10908,14 @@ self: super: with self; {
 
   packvers = callPackage ../development/python-modules/packvers { };
 
+  pacparser = toPythonModule (
+    pkgs.pacparser.override {
+      inherit python;
+      enablePython = true;
+      pythonPackages = self;
+    }
+  );
+
   pad4pi = callPackage ../development/python-modules/pad4pi { };
 
   paddle-bfloat = callPackage ../development/python-modules/paddle-bfloat { };
