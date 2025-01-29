From: "Alexandre Cavalheiro S. Tiago da Silva" <contact@thewizard.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia_oc: add driver runpath hook
Date: Wed, 29 Jan 2025 03:03:10 +0000
Message-ID: <377684.patch.d1e4dfa05782@nixpkgs.nixlore.dev>
In-Reply-To: <377684@nixpkgs.nixlore.dev>
References: <377684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377684/commits/d1e4dfa05782028cd6f0eb366cc9f84da3df86ad
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the `autoAddDriverRunpath` hook to `nvidia_oc`, patching the
ELF and giving the program the path where `libnvidia-ml.so` is located.
---
 pkgs/by-name/nv/nvidia_oc/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nv/nvidia_oc/package.nix b/pkgs/by-name/nv/nvidia_oc/package.nix
index e5282d152240..1d6ca57286ae 100644
--- a/pkgs/by-name/nv/nvidia_oc/package.nix
+++ b/pkgs/by-name/nv/nvidia_oc/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  fetchFromGitHub,
   rustPlatform,
+  fetchFromGitHub,
+  autoAddDriverRunpath,
   versionCheckHook,
 }:
 
@@ -19,6 +20,10 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-DuuHqBhL25ghgcYxcOtWRArUqL9+c3d5mBrAcWTAFW8=";
 
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+  ];
+
   doInstallCheck = true;
 
   nativeInstallCheckInputs = [
