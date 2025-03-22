From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libserialport: modernize
Date: Sat, 22 Mar 2025 16:29:50 +0000
Message-ID: <392144.patch.8465fb9af9df@nixpkgs.nixlore.dev>
In-Reply-To: <392144@nixpkgs.nixlore.dev>
References: <392144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392144/commits/8465fb9af9df9012e7755da1876dd56dc6221db1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libserialport/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libserialport/package.nix b/pkgs/by-name/li/libserialport/package.nix
index 11415d4fe68e..77f9c1a4d8e6 100644
--- a/pkgs/by-name/li/libserialport/package.nix
+++ b/pkgs/by-name/li/libserialport/package.nix
@@ -7,13 +7,13 @@
   darwin,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libserialport";
   version = "0.1.2";
 
   src = fetchurl {
-    url = "https://sigrok.org/download/source/libserialport/${pname}-${version}.tar.gz";
-    sha256 = "sha256-XeuStcpywDR7B7eGhINQ3sotz9l1zmE7jg4dlHpLTKk=";
+    url = "https://sigrok.org/download/source/libserialport/libserialport-${finalAttrs.version}.tar.gz";
+    hash = "sha256-XeuStcpywDR7B7eGhINQ3sotz9l1zmE7jg4dlHpLTKk=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -21,11 +21,11 @@ stdenv.mkDerivation rec {
     lib.optional stdenv.hostPlatform.isLinux udev
     ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.IOKit;
 
-  meta = with lib; {
+  meta = {
     description = "Cross-platform shared library for serial port access";
     homepage = "https://sigrok.org/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = [ maintainers.bjornfor ];
+    license = lib.licenses.gpl3Plus;
+    platforms = with lib; platforms.linux ++ platforms.darwin;
+    maintainers = [ lib.maintainers.bjornfor ];
   };
-}
+})
