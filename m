From: "Mike Purvis" <mike.purvis@simberobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gdcm: fix build with swig 4.5
Date: Sat, 12 Dec 2026 04:59:41 +0000
Message-ID: <601166.patch.fd8377f9bd74@nixpkgs.nixlore.dev>
In-Reply-To: <601166@nixpkgs.nixlore.dev>
References: <601166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601166/commits/fd8377f9bd74c10d444a2c3369f47994a5880c96
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SWIG 4.5 dropped its Python 2 compatibility macros, so the hand-written
typemaps calling PyInt_FromLong and PyString_* no longer compile. Apply
the pending upstream fix.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gd/gdcm/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/gd/gdcm/package.nix b/pkgs/by-name/gd/gdcm/package.nix
index 1c59f19ba7eb..c3b9127ae0eb 100644
--- a/pkgs/by-name/gd/gdcm/package.nix
+++ b/pkgs/by-name/gd/gdcm/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   enableVTK ? true,
   vtk,
@@ -28,6 +29,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cRMou+b+kA++ZFEKK1aX6ihfs9HH6iHU0NPbaDzrZoo=";
   };
 
+  # Only the Python wrapping uses these files; keeping the patch conditional avoids rebuilding C++ gdcm
+  patches = lib.optionals enablePython [
+    # Fix Python bindings with SWIG >= 4.5, which dropped the Python 2 compat macros
+    # https://github.com/malaterre/GDCM/pull/232
+    (fetchpatch {
+      url = "https://github.com/malaterre/GDCM/commit/5ebde0b55256142fbfe1b86f010109144ed35251.patch";
+      hash = "sha256-O/Qtf8hhTS5cLOmDrZlhJI1XE8Edvsjr114mRHctrxQ=";
+    })
+  ];
+
   cmakeFlags = [
     "-DGDCM_BUILD_APPLICATIONS=ON"
     "-DGDCM_BUILD_SHARED_LIBS=ON"
