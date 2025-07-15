From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] gnutls: 3.8.9 -> 3.8.10
Date: Tue, 15 Jul 2025 10:59:28 +0000
Message-ID: <425387.patch.8513c75f68be@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/8513c75f68bee0b4f9aa35772cb79abf7921c4b9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2025-6395 CVE-2025-32989 CVE-2025-32988 CVE-2025-32990
https://lists.gnupg.org/pipermail/gnutls-help/2025-July/004883.html
---
 pkgs/development/libraries/gnutls/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 5d3ff4170d5d..ae58c3d77f1e 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -59,11 +59,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "gnutls";
-  version = "3.8.9";
+  version = "3.8.10";
 
   src = fetchurl {
     url = "mirror://gnupg/gnutls/v${lib.versions.majorMinor version}/gnutls-${version}.tar.xz";
-    hash = "sha256-aeET2ALRZwxNWsG5kECx8tXHwF2uxQA4E8BJtRhIIO0=";
+    hash = "sha256-23+rfM55Hncn677yM0MByCHXmlUOxVye8Ja2ELA+trc=";
   };
 
   outputs =
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
   #  - fastopen: no idea; it broke between 3.6.2 and 3.6.3 (3437fdde6 in particular)
   #  - trust-store: default trust store path (/etc/ssl/...) is missing in sandbox (3.5.11)
   #  - psk-file: no idea; it broke between 3.6.3 and 3.6.4
-  #  - ktls: requires tls module loaded into kernel
+  #  - ktls: requires tls module loaded into kernel and ktls-utils which depends on gnutls
   # Change p11-kit test to use pkg-config to find p11-kit
   postPatch =
     ''
@@ -104,6 +104,13 @@ stdenv.mkDerivation rec {
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       sed '2iexit 77' -i tests/{ktls,ktls_keyupdate}.sh
+      sed '/-DUSE_KTLS/d' -i tests/Makefile.{am,in}
+      sed '/gnutls_ktls/d' -i tests/Makefile.am
+      sed '/ENABLE_KTLS_TRUE/d' -i tests/Makefile.in
+    ''
+    # https://gitlab.com/gnutls/gnutls/-/issues/1721
+    + ''
+      sed '2iexit 77' -i tests/system-override-compress-cert.sh
     '';
 
   preConfigure = "patchShebangs .";
