From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gensim: fix build with scipy 1.13
Date: Thu, 02 May 2024 21:16:02 +0000
Message-ID: <308620.patch.2092fe477dc8@nixpkgs.nixlore.dev>
In-Reply-To: <308620@nixpkgs.nixlore.dev>
References: <308620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308620/commits/2092fe477dc812ea9d84e897c9666b1ea6919693
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.scipy update to 1.13.0 removed triu.
Patch from upstream commit replaces it with numpy.triu
if import from scipy.linalg.triu fails.

https://github.com/piskvorky/gensim/pull/3524
https://github.com/scipy/scipy/pull/19674
---
 pkgs/development/python-modules/gensim/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index f43bfb518cfb..9762cd309305 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , cython
+, fetchpatch
 , fetchPypi
 , mock
 , numpy
@@ -24,6 +25,15 @@ buildPythonPackage rec {
     hash = "sha256-maxq9v/UBoLnAVXtn5Lsv0OE1Z+1CvEg00PqXuGzCKs=";
   };
 
+  patches = [
+    # Remove after next release version: https://github.com/piskvorky/gensim/pull/3524
+    (fetchpatch {
+      name = "replace-deprecated-scipy-triu.patch";
+      url = "https://github.com/piskvorky/gensim/commit/ad68ee3f105fc37cf8db333bfb837fe889ff74ac.patch";
+      hash = "sha256-Ij6HvVD8M2amzcjihu5bo8Lk0iCPl3iIq0lcOnI6G2s=";
+    })
+  ];
+
   nativeBuildInputs = [
     cython
   ];
