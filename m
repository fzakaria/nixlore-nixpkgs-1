From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfitter: fetch from GitLab
Date: Thu, 30 Jan 2025 02:35:43 +0000
Message-ID: <377876.patch.6d22c55a7ee1@nixpkgs.nixlore.dev>
In-Reply-To: <377876@nixpkgs.nixlore.dev>
References: <377876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377876/commits/6d22c55a7ee11c0b2d34d7c4724834e9ba95152b
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xfitter.org website is dead.
---
 pkgs/by-name/xf/xfitter/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xf/xfitter/package.nix b/pkgs/by-name/xf/xfitter/package.nix
index 3ed41c91d8a7..12e0a0e8468e 100644
--- a/pkgs/by-name/xf/xfitter/package.nix
+++ b/pkgs/by-name/xf/xfitter/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   apfel,
   apfelgrid,
   applgrid,
@@ -25,10 +25,12 @@ stdenv.mkDerivation rec {
   pname = "xfitter";
   version = "2.2.0";
 
-  src = fetchurl {
-    name = "${pname}-${version}.tgz";
-    url = "https://www.xfitter.org/xFitter/xFitter/DownloadPage?action=AttachFile&do=get&target=${pname}-${version}.tgz";
-    sha256 = "sha256-ZHIQ5hOY+k0/wmpE0o4Po+RZ4MkVMk+bK1Rc6eqwwH0=";
+  src = fetchFromGitLab {
+    owner = "fitters";
+    repo = "xfitter";
+    rev = "refs/tags/2.2.0_Future_Freeze";
+    domain = "gitlab.cern.ch";
+    hash = "sha256-wanxgldvBEuAEOeVok3XgRVStcn9APd+Nj7vpRZUtGs=";
   };
 
   patches = [
