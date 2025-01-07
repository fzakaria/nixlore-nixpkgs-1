From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.init: set mainProgram
Date: Tue, 07 Jan 2025 07:55:15 +0000
Message-ID: <371715.patch.acbbc3ec7e86@nixpkgs.nixlore.dev>
In-Reply-To: <371715@nixpkgs.nixlore.dev>
References: <371715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371715/commits/acbbc3ec7e860643d873c2bcf1c2537ff2f5ce8a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/os-specific/bsd/freebsd/pkgs/init.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/init.nix b/pkgs/os-specific/bsd/freebsd/pkgs/init.nix
index d02642c712ab..842bc80461fd 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/init.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/init.nix
@@ -1,9 +1,17 @@
-{ mkDerivation, stdenv }:
+{
+  mkDerivation,
+  stdenv,
+  lib,
+}:
 mkDerivation {
   path = "sbin/init";
   extraPaths = [ "sbin/mount" ];
   NO_FSCHG = "yes";
   MK_TESTS = "no";
 
-  meta.broken = !stdenv.hostPlatform.isStatic;
+  meta = {
+    broken = !stdenv.hostPlatform.isStatic;
+    platforms = lib.platforms.freebsd;
+    mainProgram = "init";
+  };
 }
