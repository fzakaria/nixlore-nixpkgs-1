From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.ena: add updateScript
Date: Sat, 30 Nov 2024 07:01:04 +0000
Message-ID: <360326.patch.1441fa7fbe51@nixpkgs.nixlore.dev>
In-Reply-To: <360326@nixpkgs.nixlore.dev>
References: <360326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360326/commits/1441fa7fbe5150c66a89bfae919bcfeb35867450
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 pkgs/os-specific/linux/ena/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 6e6e5d7444cc..cd58ce9296b9 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -2,17 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  gitUpdater,
   kernel,
 }:
-
-stdenv.mkDerivation rec {
+let
+  rev-prefix = "ena_linux_";
   version = "2.13.0";
+in
+stdenv.mkDerivation {
+  inherit version;
   name = "ena-${version}-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "amzn";
     repo = "amzn-drivers";
-    rev = "ena_linux_${version}";
+    rev = "${rev-prefix}${version}";
     hash = "sha256-uYWKu9M/5PcHV4WdMSi0f29S7KnQft67dgjdN0AS1d8=";
   };
 
@@ -40,6 +44,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater {
+    inherit rev-prefix;
+  };
+
   meta = with lib; {
     description = "Amazon Elastic Network Adapter (ENA) driver for Linux";
     homepage = "https://github.com/amzn/amzn-drivers";
