From: "Thomas Kerber" <thomas.kerber@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chez: pin to clang-17 on aarch64 darwin
Date: Thu, 27 Mar 2025 11:19:19 +0000
Message-ID: <393687.patch.d63e00912bad@nixpkgs.nixlore.dev>
In-Reply-To: <393687@nixpkgs.nixlore.dev>
References: <393687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393687/commits/d63e00912bad061fdb93af67cc2d80a928d39a18
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chez/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chez/package.nix b/pkgs/by-name/ch/chez/package.nix
index 52ac003255ed..d423056be477 100644
--- a/pkgs/by-name/ch/chez/package.nix
+++ b/pkgs/by-name/ch/chez/package.nix
@@ -16,11 +16,9 @@
 let
   # x64 darwin fails with invalid memory reference with clang-18 & 19.
   # https://github.com/cisco/ChezScheme/issues/896
-  stdenv =
-    if args.stdenv.hostPlatform.isDarwin && args.stdenv.hostPlatform.isx86_64 then
-      llvmPackages_17.stdenv
-    else
-      args.stdenv;
+  # aarch64 darwin fails to execute `system` calls with clang-18 & 19.
+  # https://github.com/cisco/ChezScheme/issues/928
+  stdenv = if args.stdenv.hostPlatform.isDarwin then llvmPackages_17.stdenv else args.stdenv;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "chez-scheme";
