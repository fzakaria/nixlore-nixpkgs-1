From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskwarrior: 2.6.2 -> 3.0.2
Date: Sat, 08 Jun 2024 23:38:33 +0000
Message-ID: <318388.patch.4547dbde1bd9@nixpkgs.nixlore.dev>
In-Reply-To: <318388@nixpkgs.nixlore.dev>
References: <318388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318388/commits/4547dbde1bd926faeb6788c3bf34bf11155fe651
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/taskwarrior/default.nix | 53 +++++++++++++++++--
 1 file changed, 48 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/taskwarrior/default.nix b/pkgs/applications/misc/taskwarrior/default.nix
index 105d470d1358..8d297ddc0c10 100644
--- a/pkgs/applications/misc/taskwarrior/default.nix
+++ b/pkgs/applications/misc/taskwarrior/default.nix
@@ -1,30 +1,73 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libuuid, gnutls, python3, xdg-utils, installShellFiles }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, libuuid
+, gnutls
+, rustPlatform
+, python3
+, xdg-utils
+, installShellFiles
+}:
+
+rustPlatform.buildRustPackage rec {
 
-stdenv.mkDerivation rec {
   pname = "taskwarrior";
-  version = "2.6.2";
+
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "GothenburgBitFactory";
     repo = "taskwarrior";
     rev = "v${version}";
-    sha256 = "sha256-0YveqiylXJi4cdDCfnPtwCVOJbQrZYsxnXES+9B4Yfw=";
+    sha256 = "sha256-vN3X6vLuD4Fw9wpEUYLf8sboA5GIcdP5EFb41KS6d5s=";
     fetchSubmodules = true;
   };
 
+  cargoHash = "sha256-KJ2h/fTZFTu5P/N9W8maOiqGGEMqAzvVRkoB9ncdJxc=";
+
   postPatch = ''
     substituteInPlace src/commands/CmdNews.cpp \
       --replace "xdg-open" "${lib.getBin xdg-utils}/bin/xdg-open"
   '';
 
-  nativeBuildInputs = [ cmake libuuid gnutls python3 installShellFiles ];
+  nativeBuildInputs = [ cmake gnutls python3 installShellFiles ];
+
+  buildInputs = [ libuuid ];
+
+  configurePhase = ''
+    runHook preConfigure
+    cmake -S . -B build -DCMAKE_BUILD_TYPE=RelWithDebInfo
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    cmake --build build -j $NIX_BUILD_CORES
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cmake --install build --prefix $out
+    runHook postInstall
+  '';
 
   doCheck = true;
+
   preCheck = ''
     patchShebangs --build test
   '';
+
   checkTarget = "test";
 
+  checkPhase = ''
+    runHook preCheck
+    cmake --build build --target build_tests -j $NIX_BUILD_CORES
+    ctest --test-dir build -j $NIX_BUILD_CORES
+    runHook postCheck
+  '';
+
   postInstall = ''
     # ZSH is installed automatically from some reason, only bash and fish need
     # manual installation
