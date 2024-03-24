From: "itslychee" <itslychee@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.jishaku: patch hardcoded /bin/bash default to /bin/sh
Date: Sun, 24 Mar 2024 12:37:55 +0000
Message-ID: <298617.patch.fe57668bca78@nixpkgs.nixlore.dev>
In-Reply-To: <298617@nixpkgs.nixlore.dev>
References: <298617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298617/commits/fe57668bca7864c44c948ce209dfaf4a1180759b
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: a-n-n-a-l-e-e
---
 pkgs/development/python-modules/jishaku/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
index e758f4c691eb..a5bf87fbdd4a 100644
--- a/pkgs/development/python-modules/jishaku/default.nix
+++ b/pkgs/development/python-modules/jishaku/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bash,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -33,6 +34,11 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace jishaku/shell.py \
+      --replace-fail '"/bin/bash"' '"${lib.getExe bash}"'
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
