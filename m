From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libcap_ng: use github sources
Date: Wed, 25 Jun 2025 18:47:01 +0000
Message-ID: <420001.patch.1a0d09ef5209@nixpkgs.nixlore.dev>
In-Reply-To: <420001@nixpkgs.nixlore.dev>
References: <420001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420001/commits/1a0d09ef5209ac7d54f657825d6ee7545bedbcdb
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using github sources simplifies usage of update script.
It is also preferrable, as it gives less opportunity
for ingenuine preconfigured artifacts to be included
in the release tarball.

Checked using diffoscope: The output is identical to
what the build using `fetchurl` yields, apart from
the `libtool` version string in `$out/lib/libdrop_ambient.la`
and nix store hashes.
---
 pkgs/by-name/li/libcap_ng/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index a1b156bad8c8..eb67900b5e33 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
+  swig,
   testers,
 }:
 
@@ -9,14 +11,26 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libcap-ng";
   version = "0.8.5";
 
-  src = fetchurl {
-    url = "https://people.redhat.com/sgrubb/libcap-ng/libcap-ng-${finalAttrs.version}.tar.gz";
-    hash = "sha256-O6UpTRy9+pivqs+8ALavntK4PoohgXGF39hEzIx6xv8=";
+  src = fetchFromGitHub {
+    owner = "stevegrubb";
+    repo = "libcap-ng";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qcHIHG59PDPfPsXA1r4hG4QhK2qyE7AgXOwUDjIy7lE=";
   };
 
+  # NEWS needs to exist or else the build fails
+  postPatch = ''
+    touch NEWS
+  '';
+
   strictDeps = true;
   enableParallelBuilding = true;
 
+  nativeBuildInputs = [
+    autoreconfHook
+    swig
+  ];
+
   outputs = [
     "out"
     "dev"
