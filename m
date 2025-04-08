From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.linien-common: use numpy_1
Date: Tue, 08 Apr 2025 15:56:38 +0000
Message-ID: <397157.patch.bd737b3ba788@nixpkgs.nixlore.dev>
In-Reply-To: <397157@nixpkgs.nixlore.dev>
References: <397157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397157/commits/bd737b3ba788035a2f1d98810a24814fc802a4d2
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linien-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
index 18b2160d98a6..293c9dc09c0f 100644
--- a/pkgs/development/python-modules/linien-common/default.nix
+++ b/pkgs/development/python-modules/linien-common/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   setuptools,
   importlib-metadata,
-  numpy,
+  numpy_1,
   rpyc,
   scipy,
   appdirs,
@@ -35,9 +35,9 @@ buildPythonPackage rec {
 
   dependencies = [
     importlib-metadata
-    numpy
+    numpy_1
     rpyc
-    scipy
+    (scipy.override { runtimeNumpy = numpy_1; })
     appdirs
   ];
 
