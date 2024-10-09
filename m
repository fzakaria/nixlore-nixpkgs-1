From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openwebrx: update dependencies js8py 0.1.1 -> 0.1.2, owrx_connector 0.6.0 -> 0.6.2
Date: Wed, 09 Oct 2024 18:36:29 +0000
Message-ID: <347566.patch.0d8016380ac8@nixpkgs.nixlore.dev>
In-Reply-To: <347566@nixpkgs.nixlore.dev>
References: <347566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347566/commits/0d8016380ac8f06c0ec874493c7be8620567cc57
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/openwebrx/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
index a1d419bbd473..9bf2da3982d4 100644
--- a/pkgs/applications/radio/openwebrx/default.nix
+++ b/pkgs/applications/radio/openwebrx/default.nix
@@ -1,20 +1,18 @@
 { stdenv, lib, buildPythonPackage, buildPythonApplication, fetchFromGitHub
-, pkg-config, cmake, setuptools
-, libsamplerate, fftwFloat
-, rtl-sdr, soapysdr-with-plugins, csdr, pycsdr, pydigiham, direwolf, sox, wsjtx, codecserver
-}:
+, pkg-config, cmake, setuptools, libsamplerate, fftwFloat, rtl-sdr
+, soapysdr-with-plugins, csdr, pycsdr, pydigiham, direwolf, sox, wsjtx
+, codecserver }:
 
 let
-
   js8py = buildPythonPackage rec {
     pname = "js8py";
-    version = "0.1.1";
+    version = "0.1.2";
 
     src = fetchFromGitHub {
       owner = "jketterl";
       repo = pname;
       rev = version;
-      sha256 = "1j80zclg1cl5clqd00qqa16prz7cyc32bvxqz2mh540cirygq24w";
+      sha256 = "sha256-06ilrMowapJRqBdAkoWkoM00kq/36uin1bBESVN3JdI=";
     };
 
     pythonImportsCheck = [ "js8py" "test" ];
@@ -29,13 +27,13 @@ let
 
   owrx_connector = stdenv.mkDerivation rec {
     pname = "owrx_connector";
-    version = "0.6.0";
+    version = "0.6.2";
 
     src = fetchFromGitHub {
       owner = "jketterl";
       repo = pname;
       rev = version;
-      sha256 = "sha256-1H0TJ8QN3b6Lof5TWvyokhCeN+dN7ITwzRvEo2X8OWc=";
+      sha256 = "sha256-2gGfEj5LkeQmPxX0vaSTX7sWdjHncqmLHY83/yFBwO8=";
     };
 
     nativeBuildInputs = [
