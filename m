From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cryptg: 0.4 -> 0.5
Date: Sat, 19 Oct 2024 22:25:32 +0000
Message-ID: <349876.patch.6be8cf551ba6@nixpkgs.nixlore.dev>
In-Reply-To: <349876@nixpkgs.nixlore.dev>
References: <349876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349876/commits/6be8cf551ba6abb97d1c2c7c00b8e7786df41429
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cher-nov/cryptg/compare/v0.4...v0.5
---
 .../python-modules/cryptg/default.nix         | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cryptg/default.nix b/pkgs/development/python-modules/cryptg/default.nix
index c038eb46668a..11492f912a75 100644
--- a/pkgs/development/python-modules/cryptg/default.nix
+++ b/pkgs/development/python-modules/cryptg/default.nix
@@ -7,14 +7,15 @@
   cargo,
   rustPlatform,
   rustc,
+  setuptools,
   setuptools-rust,
   libiconv,
 }:
 
 buildPythonPackage rec {
   pname = "cryptg";
-  version = "0.4";
-  format = "setuptools";
+  version = "0.5";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -22,16 +23,20 @@ buildPythonPackage rec {
     owner = "cher-nov";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-2HP1mKGPr8wOL5B0APJks3EVBicX2iMFI7vLJGTa1PM=";
+    hash = "sha256-uJfMetplTyRT95P/8ljz4H4ASYMXEM7jROWSpjftKjU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
-    hash = "sha256-AqSVFOB9Lfvk9h3GtoYlEOXBEt7YZYLhCDNKM9upQ2U=";
+    hash = "sha256-HDMztt7/ZpPlpy0IMGuWGGo4vwKhraFTmTTPr9tC+Ok=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
+    setuptools
     setuptools-rust
+  ];
+
+  nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustc
     cargo
@@ -44,6 +49,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cryptg" ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "setuptools[core]" "setuptools"
+  '';
+
   meta = with lib; {
     description = "Official Telethon extension to provide much faster cryptography for Telegram API requests";
     homepage = "https://github.com/cher-nov/cryptg";
