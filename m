From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "guile: workaround for libunistring / darwin libiconv"
Date: Thu, 12 Dec 2024 07:11:17 +0000
Message-ID: <364495.patch.5587af11e344@nixpkgs.nixlore.dev>
In-Reply-To: <364495@nixpkgs.nixlore.dev>
References: <364495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364495/commits/5587af11e3446f6233c2486da9b5dcf8b8f7902b
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 76cca7e72cdc966615f3c157c2c230c640d29c27.

workaround is unneeded with commit
0182edcf58c8603704ec4a285e2ecf4733a9e5d1
---
 pkgs/development/interpreters/guile/2.0.nix | 9 +--------
 pkgs/development/interpreters/guile/2.2.nix | 9 +--------
 pkgs/development/interpreters/guile/3.0.nix | 9 +--------
 3 files changed, 3 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
index 73b813c6b003..ad542da64325 100644
--- a/pkgs/development/interpreters/guile/2.0.nix
+++ b/pkgs/development/interpreters/guile/2.0.nix
@@ -11,22 +11,15 @@
   libffi,
   libtool,
   libunistring,
-  libiconvReal,
   makeWrapper,
   pkg-config,
   pkgsBuildBuild,
   readline,
-}@args:
+}:
 
 let
   # Do either a coverage analysis build or a standard build.
   builder = if coverageAnalysis != null then coverageAnalysis else stdenv.mkDerivation;
-  # workaround for libiconv bug in macOS 14/15
-  libunistring =
-    if stdenv.hostPlatform.isDarwin then
-      args.libunistring.override { libiconv = libiconvReal; }
-    else
-      args.libunistring;
 in
 builder rec {
   pname = "guile";
diff --git a/pkgs/development/interpreters/guile/2.2.nix b/pkgs/development/interpreters/guile/2.2.nix
index 1e027408ef67..deb74210bdb7 100644
--- a/pkgs/development/interpreters/guile/2.2.nix
+++ b/pkgs/development/interpreters/guile/2.2.nix
@@ -11,22 +11,15 @@
   libffi,
   libtool,
   libunistring,
-  libiconvReal,
   makeWrapper,
   pkg-config,
   pkgsBuildBuild,
   readline,
-}@args:
+}:
 
 let
   # Do either a coverage analysis build or a standard build.
   builder = if coverageAnalysis != null then coverageAnalysis else stdenv.mkDerivation;
-  # workaround for libiconv bug in macOS 14/15
-  libunistring =
-    if stdenv.hostPlatform.isDarwin then
-      args.libunistring.override { libiconv = libiconvReal; }
-    else
-      args.libunistring;
 in
 builder rec {
   pname = "guile";
diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
index a1227d1774c9..473c05ea8383 100644
--- a/pkgs/development/interpreters/guile/3.0.nix
+++ b/pkgs/development/interpreters/guile/3.0.nix
@@ -11,24 +11,17 @@
   libffi,
   libtool,
   libunistring,
-  libiconvReal,
   libxcrypt,
   makeWrapper,
   pkg-config,
   pkgsBuildBuild,
   readline,
   writeScript,
-}@args:
+}:
 
 let
   # Do either a coverage analysis build or a standard build.
   builder = if coverageAnalysis != null then coverageAnalysis else stdenv.mkDerivation;
-  # workaround for libiconv bug in macOS 14/15
-  libunistring =
-    if stdenv.hostPlatform.isDarwin then
-      args.libunistring.override { libiconv = libiconvReal; }
-    else
-      args.libunistring;
 in
 builder rec {
   pname = "guile";
