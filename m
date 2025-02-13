From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-satellite: 1.3.0 -> 1.4.1
Date: Thu, 13 Feb 2025 00:31:26 +0000
Message-ID: <381609.patch.fd640fe6a92b@nixpkgs.nixlore.dev>
In-Reply-To: <381609@nixpkgs.nixlore.dev>
References: <381609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381609/commits/fd640fe6a92bd829e0794873990d91141c1a3d2d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/wyoming-satellite/blob/refs/tags/v1.4.1/CHANGELOG.md
---
 pkgs/by-name/wy/wyoming-satellite/package.nix | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-satellite/package.nix b/pkgs/by-name/wy/wyoming-satellite/package.nix
index d0186822ab7d..adf4d0b7c029 100644
--- a/pkgs/by-name/wy/wyoming-satellite/package.nix
+++ b/pkgs/by-name/wy/wyoming-satellite/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch2,
 }:
 
 let
@@ -21,16 +22,24 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "wyoming-satellite";
-  version = "1.3.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "wyoming-satellite";
     tag = "v${version}";
-    hash = "sha256-9UgfD0Hs/IgOszd/QBbe6DYY6kBWh7q/e57gghQ1/Bk=";
+    hash = "sha256-sAtyyS60Fr6iFE3tTxEgAjhmX6O5WjWwb9rk+phzrtM=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/rhasspy/wyoming-satellite/pull/285
+      url = "https://github.com/rhasspy/wyoming-satellite/commit/69465fd56011179cb92e7ce95da2e79fb06a83fb.patch";
+      hash = "sha256-njJ8kIVGOpYK6bDeGow3OSNHxKQ9NsUKAR3+lEUH3GE=";
+    })
+  ];
+
   build-system = with python.pkgs; [
     setuptools
   ];
@@ -46,14 +55,19 @@ python.pkgs.buildPythonApplication rec {
     zeroconf
   ];
 
-  optional-dependencies = {
+  optional-dependencies = lib.fix (self: {
+    all = self.silerovad ++ self.webrtc;
+    respeaker = with python3Packages; [
+      gpiozero
+      spidev
+    ];
     silerovad = with python3Packages; [
       pysilero-vad
     ];
     webrtc = with python3Packages; [
       webrtc-noise-gain
     ];
-  };
+  });
 
   pythonImportsCheck = [
     "wyoming_satellite"
