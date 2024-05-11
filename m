From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nut: 2.8.0 -> 2.8.2 BUILD FAILURE
Date: Sat, 11 May 2024 17:04:37 +0000
Message-ID: <310887.patch.f0272883d8b6@nixpkgs.nixlore.dev>
In-Reply-To: <310887@nixpkgs.nixlore.dev>
References: <310887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310887/commits/f0272883d8b60ca1119d24a44a8d6e536d3f7b9c
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nut/default.nix        | 19 ++++++++++++-------
 .../misc/nut/hardcode-paths.patch             |  2 +-
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
index a574520a5af6..094ade058886 100644
--- a/pkgs/applications/misc/nut/default.nix
+++ b/pkgs/applications/misc/nut/default.nix
@@ -3,7 +3,8 @@
 , autoreconfHook
 , avahi
 , coreutils
-, fetchurl
+, fetchFromGitHub
+, nix-update-script
 , freeipmi
 , gd
 , i2c-tools
@@ -21,13 +22,15 @@
 , gnused
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nut";
-  version = "2.8.0";
+  version = "2.8.2";
 
-  src = fetchurl {
-    url = "https://networkupstools.org/source/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-w+WnCNp5e3xwtlPTexIGoAD8tQO4VRn+TN9jU/eSv+U=";
+  src = fetchFromGitHub {
+    owner = "networkupstools";
+    repo = "nut";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-o8X9z/LVGIb5nU5+VVSGmj3vW6UTaaBFd7FHXsiy0W8=";
   };
 
   patches = [
@@ -90,6 +93,8 @@ stdenv.mkDerivation rec {
     rm $out/etc/udev/rules.d/52-nut-ipmipsu.rules
   '';
 
+  passthru.updateScript = nix-update-script {};
+
   meta = with lib; {
     description = "Network UPS Tools";
     longDescription = ''
@@ -103,4 +108,4 @@ stdenv.mkDerivation rec {
     license = with licenses; [ gpl1Plus gpl2Plus gpl3Plus ];
     priority = 10;
   };
-}
+})
diff --git a/pkgs/applications/misc/nut/hardcode-paths.patch b/pkgs/applications/misc/nut/hardcode-paths.patch
index a58d402a2058..d87f11779f46 100644
--- a/pkgs/applications/misc/nut/hardcode-paths.patch
+++ b/pkgs/applications/misc/nut/hardcode-paths.patch
@@ -3,7 +3,7 @@
 @@ -991,6 +991,12 @@ ssize_t select_write(const int fd, const void *buf, const size_t buflen, const t
   * communications media and/or vendor protocol.
   */
- static const char * search_paths[] = {
+ static const char * search_paths_builtin[] = {
 +	"@avahi@",
 +	"@freeipmi@",
 +	"@libusb@",
