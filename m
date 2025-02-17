From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <git@benno.five.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prl-tools: add wayland dependency
Date: Mon, 17 Feb 2025 08:20:54 +0000
Message-ID: <382771.patch.fa99d1c74542@nixpkgs.nixlore.dev>
In-Reply-To: <382771@nixpkgs.nixlore.dev>
References: <382771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382771/commits/fa99d1c7454292a9ae06583da03023eeb5fe2d59
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for prlcc to function correctly in wayland sessions.

Previously, when using wayland, prlcc did not detect the session.
Features such as 'Use all displays in Full Screen' and adjusting the
resolution based on host window size were thus not available in Wayland
sessions.
---
 pkgs/os-specific/linux/prl-tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
index 935fcb4001fc..0de175e9025a 100644
--- a/pkgs/os-specific/linux/prl-tools/default.nix
+++ b/pkgs/os-specific/linux/prl-tools/default.nix
@@ -20,6 +20,7 @@
   netcat,
   timetrap,
   util-linux,
+  wayland,
 }:
 
 let
@@ -29,6 +30,7 @@ let
   libPath = lib.concatStringsSep ":" [
     "${glib.out}/lib"
     "${xorg.libXrandr}/lib"
+    "${wayland.out}/lib"
   ];
   scriptPath = lib.concatStringsSep ":" [
     "${bash}/bin"
