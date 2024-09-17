From: "Raroh73" <96078496+Raroh73@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xone: fix kernel 6.11 compatibility
Date: Tue, 17 Sep 2024 12:34:25 +0000
Message-ID: <342528.patch.ff4117b690cc@nixpkgs.nixlore.dev>
In-Reply-To: <342528@nixpkgs.nixlore.dev>
References: <342528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342528/commits/ff4117b690cc2e8ad6cc2a1f0b82b302db9c0d50
X-GitHub-Login: Raroh73
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xone/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index b61b24229188..b0da374d9874 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, kernel }:
+{ stdenv, lib, fetchFromGitHub, kernel, fetchpatch }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xone";
@@ -11,6 +11,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-srAEw1ai5KT0rmVUL3Dut9R2mNb00AAZVCcINikh2sM=";
   };
 
+  patches = [
+    # Fix build on kernel 6.11
+    # https://github.com/medusalix/xone/pull/48
+    (fetchpatch {
+      name = "kernel-6.11.patch";
+      url = "https://github.com/medusalix/xone/commit/28df566c38e0ee500fd5f74643fc35f21a4ff696.patch";
+      hash = "sha256-X14oZmxqqZJoBZxPXGZ9R8BAugx/hkSOgXlGwR5QCm8=";
+    })
+  ];
+
   setSourceRoot = ''
     export sourceRoot=$(pwd)/${finalAttrs.src.name}
   '';
