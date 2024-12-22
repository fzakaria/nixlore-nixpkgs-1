From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.jenkins-job-builder: 6.4.1 -> 6.4.2
Date: Sun, 22 Dec 2024 04:19:46 +0000
Message-ID: <367285.patch.3c1d71c5b880@nixpkgs.nixlore.dev>
In-Reply-To: <367285@nixpkgs.nixlore.dev>
References: <367285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367285/commits/3c1d71c5b880265c1cfb61dcf94afc9f09620a1a
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jenkins-job-builder/default.nix   | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
index 479abaffd66f..a7b5e7027267 100644
--- a/pkgs/development/python-modules/jenkins-job-builder/default.nix
+++ b/pkgs/development/python-modules/jenkins-job-builder/default.nix
@@ -11,29 +11,21 @@
   stevedore,
   pytestCheckHook,
   setuptools,
-  fetchpatch,
   testtools,
   pytest-mock,
 }:
 
 buildPythonPackage rec {
   pname = "jenkins-job-builder";
-  version = "6.4.1";
+  version = "6.4.2";
 
   build-system = [ setuptools ];
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Re7rNAcm0cpSx1tmSzTjfDlW7y236lzFKFjVw0uUTmw=";
+    hash = "sha256-G+DVRd6o3GwTdFNnJkotIidrxexJZSdgCGXTA4KnJJA=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://opendev.org/jjb/jenkins-job-builder/commit/7bf0dacd80d6da7b8562db05f9187140e42947c8.patch";
-      hash = "sha256-2z7axGgVV5Z7A11JiQhlrjjXDKYe+X6NrJEuXd986Do=";
-    })
-  ];
-
   postPatch = ''
     export HOME=$(mktemp -d)
   '';
