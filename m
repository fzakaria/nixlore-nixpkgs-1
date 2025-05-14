From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lxml: fix build with cython 3.1.0
Date: Wed, 14 May 2025 09:37:23 +0000
Message-ID: <406984.patch.fe6e9c60a780@nixpkgs.nixlore.dev>
In-Reply-To: <406984@nixpkgs.nixlore.dev>
References: <406984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406984/commits/fe6e9c60a7800f302ad11d11fd9c4e64a5782f7a
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxml/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix
index f3f520f6ffb8..8b117222b370 100644
--- a/pkgs/development/python-modules/lxml/default.nix
+++ b/pkgs/development/python-modules/lxml/default.nix
@@ -3,6 +3,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   cython,
@@ -27,6 +28,14 @@ buildPythonPackage rec {
     hash = "sha256-TGv2ZZQ7GU+fAWRApESUL1bbxQobbmLai8wr09xYOUw=";
   };
 
+  patches = lib.optionals (lib.versionOlder version "5.5") [
+    # Fix for Cython 3.1.0 that should be included in lxml version 5.5
+    (fetchpatch {
+      url = "https://github.com/lxml/lxml/commit/6d5d6aed2e38e1abc625f29c0b3e97fc8c60ae3b.patch";
+      hash = "sha256-HQTJZTfMqRc8mwyeNoRFFbYy8f1GBScMPqUiyQB3lHE=";
+    })
+  ];
+
   # setuptoolsBuildPhase needs dependencies to be passed through nativeBuildInputs
   nativeBuildInputs = [
     libxml2.dev
