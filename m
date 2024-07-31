From: "j-brn" <me@jbrn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kvmfr: fix build for linux-6_10
Date: Wed, 31 Jul 2024 06:08:41 +0000
Message-ID: <331206.patch.83da4f513d88@nixpkgs.nixlore.dev>
In-Reply-To: <331206@nixpkgs.nixlore.dev>
References: <331206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331206/commits/83da4f513d8880707ef3886523539340f12b9426
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kvmfr/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
index 3224fc137db1..77739f06cc17 100644
--- a/pkgs/os-specific/linux/kvmfr/default.nix
+++ b/pkgs/os-specific/linux/kvmfr/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, kernel, looking-glass-client }:
+{ lib, stdenv, fetchpatch, kernel, looking-glass-client }:
 
 stdenv.mkDerivation {
   pname = "kvmfr";
@@ -9,6 +9,15 @@ stdenv.mkDerivation {
   hardeningDisable = [ "pic" "format" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
+  patches = [
+    # fix build for linux-6_10
+    (fetchpatch {
+      url = "https://github.com/gnif/LookingGlass/commit/7305ce36af211220419eeab302ff28793d515df2.patch";
+      hash = "sha256-97nZsIH+jKCvSIPf1XPf3i8Wbr24almFZzMOhjhLOYk=";
+      stripLen = 1;
+    })
+  ];
+
   makeFlags = [
     "KVER=${kernel.modDirVersion}"
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
