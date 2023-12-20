From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja-frontend: refactor into a FOD
Date: Wed, 20 Dec 2023 22:52:25 +0000
Message-ID: <275736.patch.ad53d193fe42@nixpkgs.nixlore.dev>
In-Reply-To: <275736@nixpkgs.nixlore.dev>
References: <275736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275736/commits/ad53d193fe420c68676bfaacd916d2ec6601502c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/vikunja/frontend.nix | 23 +++++-----------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/servers/web-apps/vikunja/frontend.nix b/pkgs/servers/web-apps/vikunja/frontend.nix
index 65e3df5b47a7..2994a81f0379 100644
--- a/pkgs/servers/web-apps/vikunja/frontend.nix
+++ b/pkgs/servers/web-apps/vikunja/frontend.nix
@@ -1,26 +1,13 @@
-{ stdenv, lib, fetchurl, unzip, nixosTests, ... }:
+{ lib, fetchzip, nixosTests, ... }:
 
-stdenv.mkDerivation rec {
+fetchzip rec {
   pname = "vikunja-frontend";
   version = "0.22.0";
 
-  src = fetchurl {
-    url = "https://dl.vikunja.io/frontend/${pname}-${version}.zip";
-    hash = "sha256-LYU1IGAhSZOwMI44HW5IfcBKs9RkU/IXGVgPGDKnKAs=";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/
-    cp -r * $out/
+  url = "https://dl.vikunja.io/frontend/${pname}-${version}.zip";
+  hash = "sha256-mMfK+58nN014ta09/mTbz/6BgQIBj6DqJSPaRtGZ3A8=";
 
-    runHook postInstall
-  '';
+  stripRoot = false;
 
   passthru.tests.vikunja = nixosTests.vikunja;
 
