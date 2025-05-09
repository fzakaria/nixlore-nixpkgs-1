From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nmap: check package version
Date: Fri, 09 May 2025 13:28:24 +0000
Message-ID: <405578.patch.b429d3dbfea0@nixpkgs.nixlore.dev>
In-Reply-To: <405578@nixpkgs.nixlore.dev>
References: <405578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405578/commits/b429d3dbfea0973ad6b310bd1e69270272217b06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index 2cdee798d5cc..fc929197ebe9 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  versionCheckHook,
   libpcap,
   pkg-config,
   openssl,
@@ -63,6 +64,12 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # fails 3 tests, probably needs the net
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
   meta = {
     description = "Free and open source utility for network discovery and security auditing";
     homepage = "http://www.nmap.org";
