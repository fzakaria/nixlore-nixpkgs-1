From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasdaemon: 0.8.2 -> 0.8.3
Date: Wed, 19 Mar 2025 08:10:52 +0000
Message-ID: <391220.patch.ca5c0f76fcb1@nixpkgs.nixlore.dev>
In-Reply-To: <391220@nixpkgs.nixlore.dev>
References: <391220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391220/commits/ca5c0f76fcb1e28b61bf73f6bad8198bfc65cc12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rasdaemon/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
index 27f80748b727..765d6d50e91b 100644
--- a/pkgs/by-name/ra/rasdaemon/package.nix
+++ b/pkgs/by-name/ra/rasdaemon/package.nix
@@ -1,6 +1,7 @@
 {
   autoreconfHook,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   libtraceevent,
   nix-update-script,
@@ -16,15 +17,24 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rasdaemon";
-  version = "0.8.2";
+  version = "0.8.3";
 
   src = fetchFromGitHub {
     owner = "mchehab";
     repo = "rasdaemon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-veaqAbSJvoUzkn1OLYY3t3y9Bh8dzuenpLGO2yz/yaM=";
+    hash = "sha256-SpMNkeJkjaWteWsIScRnzNILf+PtVu1sX9e6ctwm3G0=";
   };
 
+  patches = [
+    # https://github.com/mchehab/rasdaemon/pull/212
+    (fetchpatch {
+      name = "fix_buffer_overflow_in_add_event_handler_read.patch";
+      url = "https://github.com/mchehab/rasdaemon/commit/46bed1b6845bcb560d760b4cacea7df67cd6d1fd.patch";
+      hash = "sha256-5T5U2i0i/7MpHzqpPq6mn2ghSUj9O6BzY11VcySgCMo=";
+    })
+  ];
+
   strictDeps = true;
 
   enableParallelBuilding = true;
