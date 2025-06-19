From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vboot-utils: migrate to finalAttrs
Date: Thu, 19 Jun 2025 03:03:57 +0000
Message-ID: <418036.patch.e4aabc0530bc@nixpkgs.nixlore.dev>
In-Reply-To: <418036@nixpkgs.nixlore.dev>
References: <418036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418036/commits/e4aabc0530bc80210ae35cc570f93134d62aefde
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vb/vboot-utils/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vb/vboot-utils/package.nix b/pkgs/by-name/vb/vboot-utils/package.nix
index 3c9ffbf9a881..40d3246e4c37 100644
--- a/pkgs/by-name/vb/vboot-utils/package.nix
+++ b/pkgs/by-name/vb/vboot-utils/package.nix
@@ -9,13 +9,13 @@
   xz,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vboot_reference";
   version = "135.16209";
 
   src = fetchFromGitiles {
     url = "https://chromium.googlesource.com/chromiumos/platform/vboot_reference";
-    rev = "bf4b21294a1c2c6b94f400819d3fce4a905b3afe"; # refs/heads/release-R135-16209.B
+    rev = "refs/heads/release-R${finalAttrs.passthru.versionFormatted}.B";
     hash = "sha256-frg7NkK173wAHJRedtbJI5jI8Kee/VkByh5DCUzD9OA=";
   };
 
@@ -56,10 +56,14 @@ stdenv.mkDerivation {
     cp -r tests/devkeys* $out/share/vboot/
   '';
 
+  passthru = {
+    versionFormatted = lib.concatStringsSep "-" (lib.versions.splitVersion finalAttrs.version);
+  };
+
   meta = {
     description = "Chrome OS partitioning and kernel signing tools";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.jmbaur ];
   };
-}
+})
