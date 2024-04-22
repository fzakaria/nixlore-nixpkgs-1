From: "gotjoshua" <me@1zm.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xrdp update 0.10.0-beta.3
Date: Mon, 22 Apr 2024 14:34:46 +0000
Message-ID: <306013.patch.9eaf65fa6772@nixpkgs.nixlore.dev>
In-Reply-To: <306013@nixpkgs.nixlore.dev>
References: <306013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306013/commits/9eaf65fa67720437f51b147c4001293500a57c29
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/remote/xrdp/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
index 3d6d1de3d964..b44ec176f520 100644
--- a/pkgs/applications/networking/remote/xrdp/default.nix
+++ b/pkgs/applications/networking/remote/xrdp/default.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  version = "0.9.25.1";
+  version = "0.10.0-beta.3";
   patchedXrdpSrc = applyPatches {
     patches = [ ./dynamic_config.patch ];
     name = "xrdp-patched-${version}";
@@ -31,19 +31,19 @@ let
       repo = "xrdp";
       rev = "v${version}";
       fetchSubmodules = true;
-      hash = "sha256-oAs0oWkCyj3ObdJuHLfT25ZzkTrxNAXDiFU64OOP4Ow=";
+      hash = "sha256-S5Jm/zPQIA8zWOhjB7bJgNcaXUZvvjJB5+aYJF72fO8=";
     };
   };
 
   xorgxrdp = stdenv.mkDerivation rec {
     pname = "xorgxrdp";
-    version = "0.9.20";
+    version = "0.10.1";
 
     src = fetchFromGitHub {
       owner = "neutrinolabs";
       repo = "xorgxrdp";
       rev = "v${version}";
-      hash = "sha256-cAAWk/GqR5zJmh7EAzX3qJiYNl/RrDWdncdFeqsFIaU=";
+      hash = "sha256-HT8fqcqpKLfNoi9CVqGOP12gA3ZelRvD+lKgxu3LQiQ=";
     };
 
     nativeBuildInputs = [ pkg-config autoconf automake which libtool nasm ];
@@ -62,7 +62,7 @@ let
 
     preConfigure = "./bootstrap";
 
-    configureFlags = [ "XRDP_CFLAGS=-I${patchedXrdpSrc}/common"  ];
+    configureFlags = [ "XRDP_CFLAGS=-I${patchedXrdpSrc}/common" ];
 
     enableParallelBuilding = true;
   };
@@ -158,4 +158,5 @@ let
       platforms = platforms.linux;
     };
   };
-in xrdp
+in
+xrdp
