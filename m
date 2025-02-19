From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] soapysdr: fix searchPath
Date: Wed, 19 Feb 2025 06:54:04 +0000
Message-ID: <383264.patch.ab56b5c73754@nixpkgs.nixlore.dev>
In-Reply-To: <383264@nixpkgs.nixlore.dev>
References: <383264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383264/commits/ab56b5c737541401fa5265b437969348ce05ab0d
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SOAPY_SDR_ABI_VERSION isn't necessarily `major.minor`. Even among stable
versions, it can be something else.

PR #356651 updated soapysdr to a git version without updating
`searchPath`, causing soapysdr blocks in GNU Radio to be unable to find
any drivers.

Fixes https://discourse.nixos.org/t/gnu-radio-soapysdr-doesnt-detect-rtl-sdr/57310
---
 pkgs/applications/radio/soapysdr/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
index de3420fb7c79..4ee702ee1edb 100644
--- a/pkgs/applications/radio/soapysdr/default.nix
+++ b/pkgs/applications/radio/soapysdr/default.nix
@@ -17,6 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapysdr";
+  # Don't forget to change passthru.abiVersion
   version = "0.8.2-pre";
 
   src = fetchFromGitHub {
@@ -66,7 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    searchPath = "lib/SoapySDR/modules${lib.versions.majorMinor finalAttrs.version}";
+    # SOAPY_SDR_ABI_VERSION defined in include/SoapySDR/Version.h
+    abiVersion = "0.8-3";
+    searchPath = "lib/SoapySDR/modules${finalAttrs.passthru.abiVersion}";
   };
 
   meta = with lib; {
