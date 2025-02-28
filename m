From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] newt, python3Packages.snack: fix dylib name
Date: Fri, 28 Feb 2025 04:14:38 +0000
Message-ID: <385725.patch.cb1a729adc6c@nixpkgs.nixlore.dev>
In-Reply-To: <385725@nixpkgs.nixlore.dev>
References: <385725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385725/commits/cb1a729adc6c36af95d60ccdbf37a5beef5aa6a2
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newt/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/newt/package.nix b/pkgs/by-name/ne/newt/package.nix
index 4d7fd3fa2a1d..94459d70d674 100644
--- a/pkgs/by-name/ne/newt/package.nix
+++ b/pkgs/by-name/ne/newt/package.nix
@@ -58,8 +58,12 @@ stdenv.mkDerivation rec {
   ];
 
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    set -xe
     install_name_tool -id $out/lib/libnewt.so.${version} $out/lib/libnewt.so.${version}
     install_name_tool -change libnewt.so.${version} $out/lib/libnewt.so.${version} $out/bin/whiptail
+    install_name_tool -change libnewt.so.${version} $out/lib/libnewt.so.${version} \
+      $out/lib/python*/site-packages/_snack* # glob for version & suffix
+    set +x
   '';
 
   passthru.tests.pythonModule = (python3.withPackages (ps: [ ps.snack ])).overrideAttrs (
