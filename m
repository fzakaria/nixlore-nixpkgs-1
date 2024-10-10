From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] darwin.AvailabilityVersions: also generate _symbol_aliasing.h
Date: Thu, 10 Oct 2024 22:38:09 +0000
Message-ID: <347814.patch.129a959fad9f@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/129a959fad9f305f3e3019b7a428067a3b4cf18d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../AvailabilityVersions/package.nix                | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
index d5737ddd19fd..54b7628a07be 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
@@ -8,6 +8,7 @@
 
 let
   inherit (buildPackages) gnused python3;
+  xnu = apple-sdk.sourceRelease "xnu";
 in
 mkAppleDerivation (finalAttrs: {
   releaseName = "AvailabilityVersions";
@@ -47,6 +48,16 @@ mkAppleDerivation (finalAttrs: {
       --replace-fail 'f"{os.path.abspath(os.path.dirname(sys.argv[0]))}/' "\"$out/share/availability/"
     chmod a+x "$out/libexec/availability"
 
+    substitute ${xnu}/bsd/sys/make_symbol_aliasing.sh "$out/libexec/make_symbol_aliasing.sh" \
+    ${
+      if lib.versionOlder (lib.getVersion xnu) "6153.11.26" then
+        ''--replace-fail "\''${SDKROOT}/usr/local/libexec/availability.pl" "$out/libexec/availability" \''
+      else
+        ''--replace-fail "\''${SDKROOT}/\''${DRIVERKITROOT}/usr/local/libexec/availability.pl" "$out/libexec/availability" \''
+    }
+      --replace-fail '--macosx' '--macosx --threshold $SDKROOT'
+    chmod a+x "$out/libexec/make_symbol_aliasing.sh"
+
     cat <<SCRIPT > "$out/bin/gen-headers"
     #!/usr/bin/env bash
     set -eu
@@ -71,6 +82,8 @@ mkAppleDerivation (finalAttrs: {
         --preprocess "$out/share/availability/templates/\$header_src" "\$dest/include/\$header"
     done
 
+    "$out/libexec/make_symbol_aliasing.sh" \$threshold "\$dest/include/sys/_symbol_aliasing.h"
+
     # __ENVIRONMENT_OS_VERSION_MIN_REQUIRED__ is only defined by clang 17+, so define it for older versions.
     ${lib.getExe gnused} -E '/#ifndef __MAC_OS_X_VERSION_MIN_REQUIRED/{
         i#ifndef __ENVIRONMENT_OS_VERSION_MIN_REQUIRED__
