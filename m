From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gst-python: fix darwin build
Date: Thu, 29 May 2025 07:14:16 +0000
Message-ID: <411991.patch.1b126f14fae0@nixpkgs.nixlore.dev>
In-Reply-To: <411991@nixpkgs.nixlore.dev>
References: <411991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411991/commits/1b126f14fae009b02f91db582f9dbfcf7288a6a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 190b4b2f2f9b816bd11acdb71fe5bdfd673a333d)
---
 pkgs/development/python-modules/gst-python/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 301da0fc46dd..2c8d9818f9bb 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchurl,
   fetchpatch,
@@ -78,6 +79,10 @@ buildPythonPackage rec {
   # https://github.com/NixOS/nixpkgs/issues/47390
   installCheckPhase = "meson test --print-errorlogs";
 
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export DYLD_LIBRARY_PATH="${gst_all_1.gst-plugins-base}/lib"
+  '';
+
   passthru = {
     updateScript = directoryListingUpdater { };
   };
