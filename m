From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] openssh: fix CVE-2025-32728 in 9.x
Date: Sat, 17 May 2025 14:27:55 +0000
Message-ID: <407990.patch.5efe263ecd6a@nixpkgs.nixlore.dev>
In-Reply-To: <407990@nixpkgs.nixlore.dev>
References: <407990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407990/commits/5efe263ecd6a0b8ee875357880ff8b77a38dfe6f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the OpenSSH 10 relnotes:

* sshd(8): fix the DisableForwarding directive, which was failing
  to disable X11 forwarding and agent forwarding as documented.
  X11 forwarding is disabled by default in the server and agent
  forwarding is off by default in the client.
---
 pkgs/tools/networking/openssh/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index d8237cae7a3c..1a803057aa7b 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -7,6 +7,14 @@
 }:
 let
   common = opts: callPackage (import ./common.nix opts) { };
+
+  # https://github.com/advisories/GHSA-26mg-p594-q328
+  fix-cve-2025-32738 = fetchpatch {
+    name = "fix-cve-2025-32738.patch";
+    url = "https://ftp.openbsd.org/pub/OpenBSD/patches/7.6/common/013_ssh.patch.sig";
+    hash = "sha256-YF8tda2lYrSeKEp0KPqu/QHcR1rMKRnhu+Tpb8DeX9I=";
+    stripLen = 1;
+  };
 in
 {
   openssh = common rec {
@@ -18,7 +26,10 @@ in
       hash = "sha256-karbYD4IzChe3fll4RmdAlhfqU2ZTWyuW0Hhch4hVnM=";
     };
 
-    extraPatches = [ ./ssh-keysign-8.5.patch ];
+    extraPatches = [
+      ./ssh-keysign-8.5.patch
+      fix-cve-2025-32738
+    ];
     extraMeta.maintainers = lib.teams.helsinki-systems.members;
   };
 
@@ -38,6 +49,7 @@ in
       in
       [
         ./ssh-keysign-8.5.patch
+        fix-cve-2025-32738
 
         # HPN Patch from FreeBSD ports
         (fetchpatch {
@@ -77,6 +89,7 @@ in
 
     extraPatches = [
       ./ssh-keysign-8.5.patch
+      fix-cve-2025-32738
 
       (fetchpatch {
         name = "openssh-gssapi.patch";
