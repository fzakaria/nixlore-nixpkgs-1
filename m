From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audit: 4.0.2 -> 4.0.3
Date: Mon, 03 Feb 2025 22:32:47 +0000
Message-ID: <379199.patch.1d6fd5edf03d@nixpkgs.nixlore.dev>
In-Reply-To: <379199@nixpkgs.nixlore.dev>
References: <379199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379199/commits/1d6fd5edf03d3b7d3e4eab7750e1be41477a9ea9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/linux-audit/audit-userspace/releases/tag/v4.0.3
---
 pkgs/by-name/au/audit/package.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index f68c340e7c2c..0ad9ac9f055a 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitHub,
   autoreconfHook,
   bash,
   buildPackages,
@@ -18,21 +17,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "audit";
-  version = "4.0.2";
+  version = "4.0.3";
 
-  src = fetchurl {
-    url = "https://people.redhat.com/sgrubb/audit/audit-${finalAttrs.version}.tar.gz";
-    hash = "sha256-1dG11Q7kotDReHW8aua9an1bNNlVfqhHo5+uxTH6qgo=";
+  src = fetchFromGitHub {
+    owner = "linux-audit";
+    repo = "audit-userspace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+M5Nai/ruK16udsHcMwv1YoVQbCLKNuz/4FCXaLbiCw=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "static.patch";
-      url = "https://github.com/linux-audit/audit-userspace/commit/a89664b45c30a853a6f80b19730984bd78432142.patch";
-      hash = "sha256-HsaL9Bfo1MQ1JBKIS9ckNTapGk5eshjWWKh4M+e+Y9c=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace bindings/swig/src/auditswig.i \
       --replace-fail "/usr/include/linux/audit.h" \
