From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] squid: add patches for several CVEs
Date: Sat, 06 Jan 2024 21:39:10 +0000
Message-ID: <279236.patch.32f201ba1e6f@nixpkgs.nixlore.dev>
In-Reply-To: <279236@nixpkgs.nixlore.dev>
References: <279236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279236/commits/32f201ba1e6f93ef1354274d083f3935906323f0
X-GitHub-Login: magicmonty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2023-46847
CVE-2023-50269
CVE-2023-49285
CVE-2023-46848
CVE-2023-46724
CVE-2023-46846

also explicitly name those CVEs we know aren't addressed in this
version. there are still some issues mentioned in
https://megamansec.github.io/Squid-Security-Audit/ that are
un-numbered (or mis-numbered) where the status is unclear.
---
 pkgs/servers/squid/default.nix | 42 +++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/squid/default.nix b/pkgs/servers/squid/default.nix
index 5205115f8349..85ee5592fa64 100644
--- a/pkgs/servers/squid/default.nix
+++ b/pkgs/servers/squid/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchurl, perl, openldap, pam, db, cyrus_sasl, libcap
 , expat, libxml2, openssl, pkg-config, systemd
 , cppunit
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -12,6 +13,39 @@ stdenv.mkDerivation rec {
     hash = "sha256-P+XCAH2idXRGr5G275dPFUsggSCpo5OW6mgeXEq7BLU=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-46847.patch";
+      url = "http://www.squid-cache.org/Versions/v5/SQUID-2023_3.patch";
+      hash = "sha256-ofY9snWOsfHTCZcK7HbsLD0j5nP+O0eitWU4fK/mSqA=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-50269.patch";
+      url = "http://www.squid-cache.org/Versions/v5/SQUID-2023_10.patch";
+      hash = "sha256-xa81wd2WAUboUhMpDcsj33sKoIzPF00tZDY/pw76XYQ=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-49285.patch";
+      url = "http://www.squid-cache.org/Versions/v5/SQUID-2023_7.patch";
+      hash = "sha256-G6DZhHCfzoIb+q+sw0a5cMF6rSvrLhT7ntp0KiiCVSA=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-46848.patch";
+      url = "http://www.squid-cache.org/Versions/v5/SQUID-2023_5.patch";
+      hash = "sha256-aduHoEqU/XKuh57y7tUDr7zIRprfC24Ifw5Ep0aboCg=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-46724.patch";
+      url = "http://www.squid-cache.org/Versions/v5/SQUID-2023_4.patch";
+      hash = "sha256-Ptt/yweUmB3lfg/o3mdBIjzpntCkRR9wDruQNYJifmE=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-46846.patch";
+      url = "http://www.squid-cache.org/Versions/v5/SQUID-2023_1.patch";
+      hash = "sha256-Tu8oJTlYleKlZPfD3rslNfkLVcB8sjp25+N/9S423+8=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     perl openldap db cyrus_sasl expat libxml2 openssl
@@ -55,6 +89,12 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ raskin ];
-    knownVulnerabilities = [ "Squid has multiple unresolved security vulnerabilities, for more information see https://megamansec.github.io/Squid-Security-Audit/" ];
+    knownVulnerabilities = [
+      "GHSA-rj5h-46j6-q2g5"
+      "CVE-2023-5824"
+      "CVE-2023-46728"
+      "CVE-2023-49286"
+      "Several outstanding, unnumbered issues from https://megamansec.github.io/Squid-Security-Audit/ with unclear status"
+    ];
   };
 }
