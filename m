From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ostree: backport static fix for pkg-config file
Date: Sun, 16 Feb 2025 17:34:32 +0000
Message-ID: <382627.patch.8cc056c0b08f@nixpkgs.nixlore.dev>
In-Reply-To: <382627@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627/commits/8cc056c0b08f0e897febcdd61d59f06ccc0dbc58
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/ostree/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
index b6d1f6edaa37..f07e757d659d 100644
--- a/pkgs/by-name/os/ostree/package.nix
+++ b/pkgs/by-name/os/ostree/package.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, fetchpatch
 , pkg-config
 , gtk-doc
 , nixosTests
@@ -59,6 +60,13 @@ in stdenv.mkDerivation rec {
     sha256 = "sha256-VOM4fe4f8WAxoGeayitg2pCrf0omwhGCIzPH8jAAq+4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "static-pkg-config.patch";
+      url = "https://github.com/ostreedev/ostree/pull/3382.patch";
+      hash = "sha256-VCQLq4OqmojtB7WFHNNV82asgXPGq5tKoJun66eUntY=";
+    })
+  ];
 
   nativeBuildInputs = [
     autoconf
