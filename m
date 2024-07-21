From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libvmi: format with nixfmt-rfc-style
Date: Sun, 21 Jul 2024 09:51:08 +0000
Message-ID: <328873.patch.0fae3ce9627e@nixpkgs.nixlore.dev>
In-Reply-To: <328873@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873/commits/0fae3ce9627e3281b56f18415a26229cbbce3aa1
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/li/libvmi/package.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
index b350592147bc..cd8398f1889a 100644
--- a/pkgs/by-name/li/libvmi/package.nix
+++ b/pkgs/by-name/li/libvmi/package.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv,
+{
+  lib,
+  stdenv,
   fetchFromGitHub,
   autoreconfHook,
   bison,
@@ -8,7 +10,8 @@
   json_c,
   xen,
   libvirt,
-  xenSupport ? true }:
+  xenSupport ? true,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libvmi";
@@ -22,8 +25,17 @@ stdenv.mkDerivation rec {
     sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
   };
 
-  buildInputs = [ glib libvirt json_c ] ++ (lib.optional xenSupport xen);
-  nativeBuildInputs = [ autoreconfHook bison flex pkg-config ];
+  buildInputs = [
+    glib
+    libvirt
+    json_c
+  ] ++ (lib.optional xenSupport xen);
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    flex
+    pkg-config
+  ];
 
   configureFlags = lib.optional (!xenSupport) "--disable-xen";
 
@@ -42,7 +54,10 @@ stdenv.mkDerivation rec {
       details of a running virtual machine by viewing its memory, trapping on hardware events,
       and accessing the vCPU registers.
     '';
-    license = with licenses; [ gpl3 lgpl3 ];
+    license = with licenses; [
+      gpl3
+      lgpl3
+    ];
     platforms = platforms.linux;
     maintainers = [ ];
     broken = true;
