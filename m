From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] supercollider: fetch from Git src rather than release tarball
Date: Tue, 13 May 2025 05:10:22 +0000
Message-ID: <406662.patch.cec176a135d2@nixpkgs.nixlore.dev>
In-Reply-To: <406662@nixpkgs.nixlore.dev>
References: <406662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406662/commits/cec176a135d29bc957397688f4a4999bc04a9218
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release tarballs should generally be avoided as they are less likely to
be well-audited.
---
 pkgs/by-name/su/supercollider/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/supercollider/package.nix b/pkgs/by-name/su/supercollider/package.nix
index e7a762b589d9..580dd3d2b68e 100644
--- a/pkgs/by-name/su/supercollider/package.nix
+++ b/pkgs/by-name/su/supercollider/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   mkDerivation,
-  fetchurl,
+  fetchFromGitHub,
   cmake,
   runtimeShell,
   pkg-config,
@@ -32,9 +32,12 @@ mkDerivation rec {
   pname = "supercollider";
   version = "3.13.1";
 
-  src = fetchurl {
-    url = "https://github.com/supercollider/supercollider/releases/download/Version-${version}/SuperCollider-${version}-Source.tar.bz2";
-    sha256 = "sha256-aXnAFdqs/bVZMovoDV1P4mv2PtdFD2QuXHjnsnEyMSs=";
+  src = fetchFromGitHub {
+    owner = "supercollider";
+    repo = "supercollider";
+    tag = "Version-${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-WlzaZ6DG5J3U1yBB6Emhas3HUSBtOiHfh8IZ8j6zI0Y=";
   };
 
   patches = [
