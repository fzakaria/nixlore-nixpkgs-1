From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hardinfo2: 2.2.7 -> 2.2.10
Date: Sat, 29 Mar 2025 20:24:19 +0000
Message-ID: <394424.patch.39314dd6cf8f@nixpkgs.nixlore.dev>
In-Reply-To: <394424@nixpkgs.nixlore.dev>
References: <394424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394424/commits/39314dd6cf8f558aab32a94291412589034458d8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hardinfo2/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index 1e2e9f23a381..44385da328b3 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -26,17 +26,20 @@
   util-linux,
   libXdmcp,
   libXtst,
+  mesa-demos,
+  makeWrapper,
+  dmidecode,
 }:
 
 stdenv.mkDerivation (finalAtrs: {
   pname = "hardinfo2";
-  version = "2.2.7";
+  version = "2.2.10";
 
   src = fetchFromGitHub {
     owner = "hardinfo2";
     repo = "hardinfo2";
     tag = "release-${finalAtrs.version}";
-    hash = "sha256-IIH2SH4Ph25VFx652RQFZX8rL0ZlwjjfVrb+txLF3Ks=";
+    hash = "sha256-Ea1uhzAQEn8oDvWslGzrqoI2yzVDGxwTqbthfKEkYyQ=";
   };
 
   nativeBuildInputs = [
@@ -44,6 +47,7 @@ stdenv.mkDerivation (finalAtrs: {
     pkg-config
     wrapGAppsHook4
     libsForQt5.wrapQtAppsHook
+    makeWrapper
   ];
 
   preFixup = ''
@@ -80,6 +84,11 @@ stdenv.mkDerivation (finalAtrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_SERVICEDIR" "${placeholder "out"}/lib")
   ];
 
+  postFixup = ''
+    wrapProgram $out/bin/hardinfo2 \
+      --prefix PATH : "${dmidecode}/bin:${mesa-demos}/bin"
+  '';
+
   meta = {
     homepage = "http://www.hardinfo2.org";
     description = "System information and benchmarks for Linux systems";
