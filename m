From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] darwin.libiconv: use finalPackage when referencing doInstallCheck
Date: Thu, 10 Oct 2024 22:38:21 +0000
Message-ID: <347814.patch.b0884d52f2ac@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/b0884d52f2acc0de777b783e429a086917fb392c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/libiconv/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
index add64547cce9..7e1f0b8e5885 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
@@ -53,7 +53,7 @@ mkAppleDerivation (finalAttrs: {
   # `gperf` is used to generate a lookup table from module to ops functions.
   nativeBuildInputs = lib.optionals hostPlatform.isStatic [ gperf ];
 
-  mesonFlags = [ (lib.mesonBool "tests" finalAttrs.doInstallCheck) ];
+  mesonFlags = [ (lib.mesonBool "tests" finalAttrs.finalPackage.doInstallCheck) ];
 
   postBuild =
     # Add `libcharset.a` contents to `libiconv.a` to duplicate the reexport from `libiconv.dylib`.
@@ -90,7 +90,7 @@ mkAppleDerivation (finalAttrs: {
     license = [
       lib.licenses.bsd2
       lib.licenses.bsd3
-    ] ++ lib.optional finalAttrs.doInstallCheck lib.licenses.apple-psl10;
+    ] ++ lib.optional finalAttrs.finalPackage.doInstallCheck lib.licenses.apple-psl10;
     mainProgram = "iconv";
   };
 })
