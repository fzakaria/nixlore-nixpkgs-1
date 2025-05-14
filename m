From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.v86d: fix build
Date: Wed, 14 May 2025 21:35:51 +0000
Message-ID: <407173.patch.fcd0c8318d74@nixpkgs.nixlore.dev>
In-Reply-To: <407173@nixpkgs.nixlore.dev>
References: <407173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407173/commits/fcd0c8318d7484223c88bbfddcc1581522e6fa03
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
