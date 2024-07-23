From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] darwin.ICU: use `--replace-fail` with substituteInPlace
Date: Tue, 23 Jul 2024 01:00:41 +0000
Message-ID: <329289.patch.02dcaa67293a@nixpkgs.nixlore.dev>
In-Reply-To: <329289@nixpkgs.nixlore.dev>
References: <329289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329289/commits/02dcaa67293a446361df551139688d0944348b16
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/ICU/default.nix      | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
index c2c7e5ba2e31..7288b44d9ddc 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
@@ -19,25 +19,25 @@ appleDerivation {
 
   postPatch = ''
     substituteInPlace makefile \
-      --replace "/usr/bin/" "" \
-      --replace "xcrun --sdk macosx --find" "echo -n" \
-      --replace "xcrun --sdk macosx.internal --show-sdk-path" "echo -n /dev/null" \
-      --replace "-install_name " "-install_name $out"
+      --replace-fail "/usr/bin/" "" \
+      --replace-fail "xcrun --sdk macosx --find" "echo -n" \
+      --replace-fail "xcrun --sdk macosx.internal --show-sdk-path" "echo -n /dev/null" \
+      --replace-fail "-install_name " "-install_name $out"
 
     substituteInPlace icuSources/config/mh-darwin \
-      --replace "-install_name " "-install_name $out/"
+      --replace-fail "-install_name " "-install_name $out/"
 
     # drop using impure /var/db/timezone/icutz
     substituteInPlace makefile \
-      --replace '-DU_TIMEZONE_FILES_DIR=\"\\\"$(TZDATA_LOOKUP_DIR)\\\"\" -DU_TIMEZONE_PACKAGE=\"\\\"$(TZDATA_PACKAGE)\\\"\"' ""
+      --replace-fail '-DU_TIMEZONE_FILES_DIR=\"\\\"$(TZDATA_LOOKUP_DIR)\\\"\" -DU_TIMEZONE_PACKAGE=\"\\\"$(TZDATA_PACKAGE)\\\"\"' ""
 
     # FIXME: This will cause `ld: warning: OS version (12.0) too small, changing to 13.0.0`, APPLE should fix it.
     substituteInPlace makefile \
-      --replace "ZIPPERING_LDFLAGS=-Wl,-iosmac_version_min,12.0" "ZIPPERING_LDFLAGS="
+      --replace-fail "ZIPPERING_LDFLAGS=-Wl,-iosmac_version_min,12.0" "ZIPPERING_LDFLAGS="
 
     # skip test for missing encodingSamples data
     substituteInPlace icuSources/test/cintltst/ucsdetst.c \
-      --replace "&TestMailFilterCSS" "NULL"
+      --replace-fail "&TestMailFilterCSS" "NULL"
 
     patchShebangs icuSources
   '' + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
@@ -46,7 +46,7 @@ appleDerivation {
     # propagate the correct value of CC, CXX, etc, but has the following double
     # expansion that results in the empty string.
     substituteInPlace makefile \
-      --replace '$($(ENV_BUILDHOST))' '$(ENV_BUILDHOST)'
+      --replace-fail '$($(ENV_BUILDHOST))' '$(ENV_BUILDHOST)'
   '';
 
   # APPLE is using makefile to save its default configuration and call ./configure, so we hack makeFlags
