From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python312Packages.materialx: remove code for macOS < 11
Date: Fri, 03 Jan 2025 18:20:19 +0000
Message-ID: <370693.patch.9a69c7090c12@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693/commits/9a69c7090c126ef07afcdf6adf6342e88f40c946
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/materialx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
index 2e7af7b89b1f..b3ad7bbe0804 100644
--- a/pkgs/development/python-modules/materialx/default.nix
+++ b/pkgs/development/python-modules/materialx/default.nix
@@ -11,7 +11,6 @@
   openimageio,
   imath,
   python,
-  darwinMinVersionHook,
   apple-sdk_14,
 }:
 
@@ -40,7 +39,6 @@ buildPythonPackage rec {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_14
-      (darwinMinVersionHook "10.15")
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libX11
