From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.v86d: fix build
Date: Thu, 22 May 2025 08:38:45 +0000
Message-ID: <409673.patch.d4c6f7eed4d0@nixpkgs.nixlore.dev>
In-Reply-To: <409673@nixpkgs.nixlore.dev>
References: <409673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409673/commits/d4c6f7eed4d0be0acb2dcd97934a00a7ce7e9a75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fcd0c8318d7484223c88bbfddcc1581522e6fa03)
---
 pkgs/os-specific/linux/v86d/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/v86d/default.nix b/pkgs/os-specific/linux/v86d/default.nix
index e6ca1d0e99f8..f9c1ccddb232 100644
--- a/pkgs/os-specific/linux/v86d/default.nix
+++ b/pkgs/os-specific/linux/v86d/default.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation {
     patchShebangs configure
   '';
 
+  # GCC 14 makes this an error by default, remove when fixed upstream
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
+
   configureFlags = [
     "--with-klibc"
     "--with-x86emu"
