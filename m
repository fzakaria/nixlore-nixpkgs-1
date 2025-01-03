From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmsh: fix missing strptime build error
Date: Fri, 03 Jan 2025 01:56:01 +0000
Message-ID: <370448.patch.cf4c2086ac75@nixpkgs.nixlore.dev>
In-Reply-To: <370448@nixpkgs.nixlore.dev>
References: <370448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370448/commits/cf4c2086ac75479aa1be2e44a361664891c343f7
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add patch with upstream changes which fix the missing strptime build
error.

Fixes #370244
---
 pkgs/by-name/gm/gmsh/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index 7187d7299d1d..c3c7092d0b79 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   cmake,
   blas,
   lapack,
@@ -59,6 +60,10 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./fix-python.patch
+    (fetchpatch {
+      url = "https://gitlab.onelab.info/gmsh/gmsh/-/commit/7d5094fb0a5245cb435afd3f3e8c35e2ecfe70fd.patch";
+      hash = "sha256-3atm1NGsMI4KEct2xakRG6EasRpF6YRI4raoVYxBV4g=";
+    })
   ];
 
   postPatch = ''
