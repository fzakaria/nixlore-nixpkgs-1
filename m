From: "Cabia Rangris" <cab@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quodlibet: 4.6.0 -> 4.6.0-unstable-2024-08-08
Date: Wed, 07 Aug 2024 21:06:07 +0000
Message-ID: <333086.patch.5ef3c4fbb94a@nixpkgs.nixlore.dev>
In-Reply-To: <333086@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086/commits/5ef3c4fbb94a8d162128e76af7f701c181aeb13f
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix | 24 ++++---------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index d93b69c645ce..a47b01b8cf58 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   tag ? "",
 
   # build time
@@ -46,9 +45,9 @@
   xvfb-run,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "quodlibet${tag}";
-  version = "4.6.0";
+  version = "4.6.0-unstable-2024-08-08";
   pyproject = true;
 
   outputs = [
@@ -59,24 +58,11 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "quodlibet";
     repo = "quodlibet";
-    rev = "refs/tags/release-${version}";
-    hash = "sha256-dkO/CFN7Dk72xhtmcSDcwUciOPMeEjQS2mch+jSfiII=";
+    rev = "3dcf31dfc8db9806d1f73a47fdabc950d35ded1d";
+    hash = "sha256-8qWuxTvMF6ksDkbZ6wRLPCJK1cSqgGMPac/ht6qVpnA=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "python-3.12-startup.patch";
-      url = "https://patch-diff.githubusercontent.com/raw/quodlibet/quodlibet/pull/4358.patch";
-      hash = "sha256-3IjtAX2mKO/Xi/iTwT5WBD5CMTRYFED7XMm/cx+29Zc=";
-    })
-    (fetchpatch {
-      name = "more-python-3.12-fixes.patch";
-      url = "https://patch-diff.githubusercontent.com/raw/quodlibet/quodlibet/pull/4364.patch";
-      hash = "sha256-VRIQ+4e+X0kjZYuxV2wEjrFr+x5biwBtIR50K6hSfCY=";
-      excludes = [ "poetry.lock" ];
-    })
-    ./fix-gdist-python-3.12.patch
-  ];
+  patches = [ ./fix-gdist-python-3.12.patch ];
 
   build-system = [ python3.pkgs.setuptools ];
 
