From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] darwin.AvailabilityVersions: remove workaround
Date: Thu, 10 Oct 2024 22:38:10 +0000
Message-ID: <347814.patch.8e7056cc0762@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/8e7056cc0762ed21cadebfad9d2c27aae91d8fa9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch adding support for `__ENVIRONMENT_OS_VERSION_MIN_REQUIRED__`
to clang has been backported to all versions of clang in nixpkgs (except
for clang 12), allowing this workaround to be dropped.
---
 .../AvailabilityVersions/package.nix                      | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
index 54b7628a07be..ca7996e6b0cd 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
@@ -84,14 +84,6 @@ mkAppleDerivation (finalAttrs: {
 
     "$out/libexec/make_symbol_aliasing.sh" \$threshold "\$dest/include/sys/_symbol_aliasing.h"
 
-    # __ENVIRONMENT_OS_VERSION_MIN_REQUIRED__ is only defined by clang 17+, so define it for older versions.
-    ${lib.getExe gnused} -E '/#ifndef __MAC_OS_X_VERSION_MIN_REQUIRED/{
-        i#ifndef __ENVIRONMENT_OS_VERSION_MIN_REQUIRED__
-        i#define __ENVIRONMENT_OS_VERSION_MIN_REQUIRED__ __ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__
-        i#endif
-      }' \\
-      -i "\$dest/include/AvailabilityInternal.h"
-
     # Remove macros from newer SDKs because they can confuse some programs about the SDK version.
     declare -a versionParts=(\''${threshold//./ })
     if [ "\''${versionParts[0]}" == "10" ]; then
