From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nfs-ganesha: apply nixfmt, src.sha256 -> hash
Date: Thu, 10 Oct 2024 19:40:25 +0000
Message-ID: <347791.patch.5db859d4d00a@nixpkgs.nixlore.dev>
In-Reply-To: <347791@nixpkgs.nixlore.dev>
References: <347791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347791/commits/5db859d4d00a08281c4e7f0a0880962532758501
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nfs-ganesha/default.nix | 38 +++++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/nfs-ganesha/default.nix b/pkgs/servers/nfs-ganesha/default.nix
index 5531a2f1b583..53a5601c5171 100644
--- a/pkgs/servers/nfs-ganesha/default.nix
+++ b/pkgs/servers/nfs-ganesha/default.nix
@@ -1,18 +1,38 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, sphinx
-, krb5, xfsprogs, jemalloc, dbus, libcap
-, ntirpc, liburcu, bison, flex, nfs-utils, acl
-} :
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  sphinx,
+  krb5,
+  xfsprogs,
+  jemalloc,
+  dbus,
+  libcap,
+  ntirpc,
+  liburcu,
+  bison,
+  flex,
+  nfs-utils,
+  acl,
+}:
 
 stdenv.mkDerivation rec {
   pname = "nfs-ganesha";
   version = "6.1";
-  outputs = [ "out" "man" "tools" ];
+
+  outputs = [
+    "out"
+    "man"
+    "tools"
+  ];
 
   src = fetchFromGitHub {
     owner = "nfs-ganesha";
     repo = "nfs-ganesha";
     rev = "V${version}";
-    sha256 = "sha256-XQpbQ7NXVGVbm99d1ZEh1ckR5fd81xwZw8HorXHaeBk=";
+    hash = "sha256-XQpbQ7NXVGVbm99d1ZEh1ckR5fd81xwZw8HorXHaeBk=";
   };
 
   preConfigure = "cd src";
@@ -65,6 +85,10 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.lgpl3Plus;
     mainProgram = "ganesha.nfsd";
-    outputsToInstall = [ "out" "man" "tools" ];
+    outputsToInstall = [
+      "out"
+      "man"
+      "tools"
+    ];
   };
 }
