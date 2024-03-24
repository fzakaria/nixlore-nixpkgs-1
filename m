From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] nagiosPlugins.check_ssl_cert: format with nixfmt-rfc-style
Date: Sun, 24 Mar 2024 22:43:49 +0000
Message-ID: <298757.patch.1d8986b021e8@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757/commits/1d8986b021e81fee962c6da835046d1ba0170ad2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios-plugins/check_ssl_cert/default.nix | 65 ++++++++++++-------
 1 file changed, 40 insertions(+), 25 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
index a8043d57148a..c31f28dbfdc9 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
@@ -1,18 +1,19 @@
-{ lib
-, stdenv
-, bc
-, bind # host and dig binary
-, coreutils # date and timeout binary
-, curl
-, fetchFromGitHub
-, file
-, iproute2
-, makeWrapper
-, netcat-gnu
-, nmap
-, openssl
-, python3
-, which
+{
+  bc,
+  bind,
+  coreutils,
+  curl,
+  fetchFromGitHub,
+  file,
+  iproute2,
+  lib,
+  makeWrapper,
+  netcat-gnu,
+  nmap,
+  openssl,
+  python3,
+  stdenv,
+  which,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,9 +27,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-HVif2pjVumrf2YFSHbNiL9pfXy8XNeXHRgaIlx/Tzds=";
   };
 
-  nativeBuildInputs = [
-    makeWrapper
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
   makeFlags = [
     "DESTDIR=$(out)/bin"
@@ -37,16 +36,32 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram $out/bin/check_ssl_cert \
-      --prefix PATH : "${lib.makeBinPath ([ openssl file which curl bc coreutils bind nmap netcat-gnu python3 ] ++ lib.optional stdenv.hostPlatform.isLinux iproute2) }"
+      --prefix PATH : "${
+        lib.makeBinPath (
+          [
+            bc
+            bind # host and dig binary
+            coreutils # date and timeout binary
+            curl
+            file
+            netcat-gnu
+            nmap
+            openssl
+            python3
+            which
+          ]
+          ++ lib.optional stdenv.hostPlatform.isLinux iproute2
+        )
+      }"
   '';
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/matteocorti/check_ssl_cert/releases/tag/v${version}";
     description = "Nagios plugin to check the CA and validity of an X.509 certificate";
-    mainProgram = "check_ssl_cert";
     homepage = "https://github.com/matteocorti/check_ssl_cert";
-    changelog = "https://github.com/matteocorti/check_ssl_cert/releases/tag/v${version}";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ fab ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "check_ssl_cert";
+    maintainers = with lib.maintainers; [ fab ];
+    platforms = lib.platforms.all;
   };
 }
