From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: cog: 0.8.1 -> 0.18.2
Date: Fri, 16 Feb 2024 21:38:51 +0000
Message-ID: <289385.patch.181e1a82388a@nixpkgs.nixlore.dev>
In-Reply-To: <289385@nixpkgs.nixlore.dev>
References: <289385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289385/commits/181e1a82388a29bea78c67de5a1ce209d37e1d8c
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cog/default.nix | 26 +++++---------------------
 1 file changed, 5 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/web/cog/default.nix b/pkgs/development/web/cog/default.nix
index c350149f32e2..972641942015 100644
--- a/pkgs/development/web/cog/default.nix
+++ b/pkgs/development/web/cog/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, cmake
+, meson
 , pkg-config
 , wayland
 , wayland-protocols
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cog";
-  version = "0.8.1";
+  version = "0.18.2";
 
   src = fetchFromGitHub {
     owner = "igalia";
     repo = "cog";
-    rev = "v${version}";
-    sha256 = "sha256-eF7rvOjZntcMmn622342yqfp4ksZ6R/FFBT36bYCViE=";
+    rev = version;
+    sha256 = "sha256-Ss1wZREE56BzLf/2ec7Qv/tc7HiMfXJKaNpP7WJa9xg=";
   };
 
   buildInputs = [
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
-    cmake
+    meson
     pkg-config
     wayland
     makeWrapper
@@ -49,22 +49,6 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  cmakeFlags = [
-    "-DCOG_USE_WEBKITGTK=ON"
-  ];
-
-  # https://github.com/Igalia/cog/issues/438
-  postPatch = ''
-    substituteInPlace core/cogcore.pc.in \
-      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
-  '';
-
-  # not ideal, see https://github.com/WebPlatformForEmbedded/libwpe/issues/59
-  preFixup = ''
-    wrapProgram $out/bin/cog \
-      --prefix LD_LIBRARY_PATH : ${libwpe-fdo}/lib
-  '';
-
   meta = with lib; {
     description = "A small single “window” launcher for the WebKit WPE port";
     license = licenses.mit;
