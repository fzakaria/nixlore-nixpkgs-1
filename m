From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] libapparmor: avoid generating __pycache__ in tests
Date: Fri, 20 Jun 2025 07:41:13 +0000
Message-ID: <418358.patch.d30c9ed4228e@nixpkgs.nixlore.dev>
In-Reply-To: <418358@nixpkgs.nixlore.dev>
References: <418358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418358/commits/d30c9ed4228eb6a3b3e1577fb2b4d4824a6fff59
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR: https://gitlab.com/apparmor/apparmor/-/merge_requests/1697
Closes https://github.com/NixOS/nixpkgs/issues/409032

The upstream Make procedure spawns apparmor tests in a stripped environment.
This results in pycache files that contain the actual current timestamp.
Solution: Don't generate pyc files while running tests.
`setup.py` will already correctly generate the `__pycache__`,
respecting the reproducibility flags.

(cherry picked from commit 6c085c8ead0779b20a55e6936c31607e62561e46)
---
 pkgs/by-name/li/libapparmor/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
index a0b305a85653..37f941e3dac6 100644
--- a/pkgs/by-name/li/libapparmor/package.nix
+++ b/pkgs/by-name/li/libapparmor/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  fetchpatch2,
   autoreconfHook,
   autoconf-archive,
   pkg-config,
@@ -42,6 +43,17 @@ stdenv.mkDerivation (finalAttrs: {
   };
   sourceRoot = "${finalAttrs.src.name}/libraries/libapparmor";
 
+  patches = [
+    # avoid creating non-reproducible pycache in check phase
+    # https://gitlab.com/apparmor/apparmor/-/merge_requests/1697
+    # remove on next release
+    (fetchpatch2 {
+      url = "https://gitlab.com/apparmor/apparmor/-/commit/b50ee983522f0efb5920676db545ae25b2e8998d.patch";
+      hash = "sha256-AXl0osJHX4uUGppiOuHjpvlSRChqGyRCqv+8TYoLYMk=";
+      stripLen = 2;
+    })
+  ];
+
   postPatch = ''
     substituteInPlace swig/perl/Makefile.am \
       --replace-fail install_vendor install_site
