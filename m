From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iptables: reformat
Date: Tue, 03 Sep 2024 19:57:09 +0000
Message-ID: <339332.patch.13b899897c3a@nixpkgs.nixlore.dev>
In-Reply-To: <339332@nixpkgs.nixlore.dev>
References: <339332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339332/commits/13b899897c3a16250cfa77a95ee4d8540cad1930
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/iptables/default.nix | 41 +++++++++++++++++----
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
index 29abc5aaed2f..5289a954e462 100644
--- a/pkgs/os-specific/linux/iptables/default.nix
+++ b/pkgs/os-specific/linux/iptables/default.nix
@@ -1,8 +1,19 @@
-{ lib, stdenv, fetchurl
-, autoreconfHook, pkg-config, pruneLibtoolFiles, flex, bison
-, libmnl, libnetfilter_conntrack, libnfnetlink, libnftnl, libpcap
-, nftablesCompat ? true
-, gitUpdater
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  pkg-config,
+  pruneLibtoolFiles,
+  flex,
+  bison,
+  libmnl,
+  libnetfilter_conntrack,
+  libnfnetlink,
+  libnftnl,
+  libpcap,
+  nftablesCompat ? true,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
@@ -14,13 +25,27 @@ stdenv.mkDerivation rec {
     sha256 = "XMJVwYk1bjF9BwdVzpNx62Oht4PDRJj7jDAmTzzFnJw=";
   };
 
-  outputs = [ "out" "dev" "man" ];
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
 
   nativeBuildInputs = [
-    autoreconfHook pkg-config pruneLibtoolFiles flex bison
+    autoreconfHook
+    pkg-config
+    pruneLibtoolFiles
+    flex
+    bison
   ];
 
-  buildInputs = [ libmnl libnetfilter_conntrack libnfnetlink libnftnl libpcap ];
+  buildInputs = [
+    libmnl
+    libnetfilter_conntrack
+    libnfnetlink
+    libnftnl
+    libpcap
+  ];
 
   configureFlags = [
     "--enable-bpf-compiler"
