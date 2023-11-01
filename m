From: "Matt Whiteley" <mwhiteley@fastly.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] use meson to build and install
Date: Wed, 01 Nov 2023 00:45:18 +0000
Message-ID: <264701.patch.234797a1421c@nixpkgs.nixlore.dev>
In-Reply-To: <264701@nixpkgs.nixlore.dev>
References: <264701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264701/commits/234797a1421c94aea89bbfe95418b1827c2e49b8
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simde/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/si/simde/package.nix b/pkgs/by-name/si/simde/package.nix
index 686fed8182a9..85ec1ac5f5b1 100644
--- a/pkgs/by-name/si/simde/package.nix
+++ b/pkgs/by-name/si/simde/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub }:
+{ stdenv, lib, fetchFromGitHub, meson, ninja }:
 
 stdenv.mkDerivation rec {
   pname = "simde";
@@ -11,16 +11,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-pj+zaD5o9XYkTavezcQFzM6ao0IdQP1zjP9L4vcCyEY=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/include
-    cp -a ${pname} $out/include
-
-    install -Dt $out/share/doc/${pname} README.md
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ meson ninja ];
 
   meta = with lib; {
     homepage = "https://simd-everywhere.github.io";
