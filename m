From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calf: 0.90.3 -> 0.90.4
Date: Wed, 11 Dec 2024 07:01:48 +0000
Message-ID: <364140.patch.7d5830634d0f@nixpkgs.nixlore.dev>
In-Reply-To: <364140@nixpkgs.nixlore.dev>
References: <364140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364140/commits/7d5830634d0fff3ff6249894ccb0c4425c7ca88e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/calf/default.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/calf/default.nix b/pkgs/applications/audio/calf/default.nix
index e35471d223fb..eee2d7f1b2dd 100644
--- a/pkgs/applications/audio/calf/default.nix
+++ b/pkgs/applications/audio/calf/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchurl,
   cairo,
   expat,
   fftwSinglePrec,
@@ -13,14 +12,18 @@
   libglade,
   lv2,
   pkg-config,
+  fetchFromGitHub,
+  cmake,
 }:
 stdenv.mkDerivation rec {
   pname = "calf";
-  version = "0.90.3";
+  version = "0.90.4";
 
-  src = fetchurl {
-    url = "https://calf-studio-gear.org/files/${pname}-${version}.tar.gz";
-    sha256 = "17x4hylgq4dn9qycsdacfxy64f5cv57n2qgkvsdp524gnqzw4az3";
+  src = fetchFromGitHub {
+    owner = "calf-studio-gear";
+    repo = "calf";
+    tag = version;
+    hash = "sha256-E9H2YG1HAhIN+zJxDKIJTkJapbNz8h9dfd5YfZp9Zp0=";
   };
 
   outputs = [
@@ -30,7 +33,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
   buildInputs = [
     cairo
