From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eglexternalplatform: 1.1 -> 1.2
Date: Mon, 09 Sep 2024 07:57:50 +0000
Message-ID: <340708.patch.c8e45153f683@nixpkgs.nixlore.dev>
In-Reply-To: <340708@nixpkgs.nixlore.dev>
References: <340708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340708/commits/c8e45153f6838025b4830a9b7f63a010a02567d2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/NVIDIA/eglexternalplatform/releases/tag/1.2
---
 .../libraries/eglexternalplatform/default.nix | 28 ++++++-------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/libraries/eglexternalplatform/default.nix b/pkgs/development/libraries/eglexternalplatform/default.nix
index 50e276372274..cd545f69f048 100644
--- a/pkgs/development/libraries/eglexternalplatform/default.nix
+++ b/pkgs/development/libraries/eglexternalplatform/default.nix
@@ -1,34 +1,22 @@
-{ stdenvNoCC
+{ stdenv
 , lib
 , fetchFromGitHub
+, meson
+, ninja
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "eglexternalplatform";
-  version = "1.1";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = "Nvidia";
     repo = "eglexternalplatform";
-    rev = "7c8f8e2218e46b1a4aa9538520919747f1184d86";
-    sha256 = "0lr5s2xa1zn220ghmbsiwgmx77l156wk54c7hybia0xpr9yr2nhb";
+    rev = version;
+    hash = "sha256-t0dka5aUv5hB4G8PbSGiIY74XIFAsmo5a7dfWb2QCLM=";
   };
 
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/include/
-    cp interface/* $out/include/
-
-    substituteInPlace eglexternalplatform.pc \
-      --replace "/usr/include/EGL" "$out/include"
-    install -Dm644 {.,$out/share/pkgconfig}/eglexternalplatform.pc
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ meson ninja ];
 
   meta = with lib; {
     description = "EGL External Platform interface";
