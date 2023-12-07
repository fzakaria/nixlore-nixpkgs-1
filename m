From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ccid: add passthru.updateScript
Date: Thu, 07 Dec 2023 13:14:12 +0000
Message-ID: <272682.patch.3cf54f81d3d7@nixpkgs.nixlore.dev>
In-Reply-To: <272682@nixpkgs.nixlore.dev>
References: <272682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272682/commits/3cf54f81d3d70ef69ef123c7f25d1e92edfe1f41
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ccid/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ccid/default.nix b/pkgs/tools/security/ccid/default.nix
index 5006007035ee..d97e6b378abf 100644
--- a/pkgs/tools/security/ccid/default.nix
+++ b/pkgs/tools/security/ccid/default.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchurl, pcsclite, pkg-config, libusb1, perl }:
+{ lib
+, stdenv
+, fetchurl
+, pcsclite
+, pkg-config
+, libusb1
+, perl
+, gitUpdater
+}:
 
 stdenv.mkDerivation rec {
   pname = "ccid";
@@ -25,6 +33,10 @@ stdenv.mkDerivation rec {
   # usually getting stripped.
   stripDebugList = ["pcsc"];
 
+  passthru.updateScript = gitUpdater {
+    url = "https://salsa.debian.org/rousseau/CCID.git";
+  };
+
   meta = with lib; {
     description = "ccid drivers for pcsclite";
     homepage = "https://ccid.apdu.fr/";
