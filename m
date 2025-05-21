From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vmware-workstation: 17.6.1 -> 17.6.3, switch to requireFile
Date: Wed, 21 May 2025 13:29:39 +0000
Message-ID: <409421.patch.f24886a97909@nixpkgs.nixlore.dev>
In-Reply-To: <409421@nixpkgs.nixlore.dev>
References: <409421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409421/commits/f24886a9790962f968b3f16c356cedb3974152bc
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a119c8042c38c2f6ea0e47bc0f0ddcc1b1a44bd)
---
 .../by-name/vm/vmware-workstation/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 6cfa6d37d990..d43da2b7dc0e 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   buildFHSEnv,
-  fetchzip,
+  requireFile,
   lib,
   zlib,
   gdbm,
@@ -35,9 +35,8 @@
 
 let
   # base - versions
-  version = "17.6.1";
-  build = "24319023";
-  baseUrl = "https://softwareupdate.vmware.com/cds/vmw-desktop/ws/${version}/${build}/linux";
+  version = "17.6.3";
+  build = "24583834";
 
   # macOS - versions
   unlockerVersion = "3.0.5";
@@ -113,13 +112,11 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals enableMacOSGuests [ unzip ];
 
-  src =
-    fetchzip {
-      url = "${baseUrl}/core/VMware-Workstation-${version}-${build}.x86_64.bundle.tar";
-      sha256 = "sha256-VzfiIawBDz0f1w3eynivW41Pn4SqvYf/8o9q14hln4s=";
-      stripRoot = false;
-    }
-    + "/VMware-Workstation-${version}-${build}.x86_64.bundle";
+  src = requireFile {
+    name = "VMware-Workstation-Full-${version}-${build}.x86_64.bundle";
+    url = "https://support.broadcom.com/group/ecx/productdownloads?subfamily=VMware%20Workstation%20Pro&freeDownloads=true";
+    hash = "sha256-eVdZF3KN7UxtC4n0q2qBvpp3PADuto0dEqwNsSVHjuA=";
+  };
 
   unpackPhase = ''
     ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${src} --extract unpacked"
