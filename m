From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] binwalk: add versionCheckHook
Date: Mon, 13 Jan 2025 10:06:13 +0000
Message-ID: <373404.patch.f723903b640a@nixpkgs.nixlore.dev>
In-Reply-To: <373404@nixpkgs.nixlore.dev>
References: <373404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373404/commits/f723903b640a88b4a689ddbff5eaac440ae891ba
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binwalk/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
index 5765c47ef07d..b897fe4a5ba3 100644
--- a/pkgs/by-name/bi/binwalk/package.nix
+++ b/pkgs/by-name/bi/binwalk/package.nix
@@ -6,6 +6,7 @@
   fontconfig,
   bzip2,
   stdenv,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -51,6 +52,10 @@ rustPlatform.buildRustPackage rec {
       "--skip=extractors::common::Chroot::make_executable"
     ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-V";
+
   meta = {
     description = "Firmware Analysis Tool";
     homepage = "https://github.com/ReFirmLabs/binwalk";
