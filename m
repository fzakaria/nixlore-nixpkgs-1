From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.bpemb: 0.3.2 -> 0.3.5
Date: Tue, 12 Mar 2024 09:14:06 +0000
Message-ID: <295263.patch.ec76cd9f7821@nixpkgs.nixlore.dev>
In-Reply-To: <295263@nixpkgs.nixlore.dev>
References: <295263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295263/commits/ec76cd9f7821667a8e97bf3bcd2ac55de45a1176
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bpemb/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/bpemb/default.nix b/pkgs/development/python-modules/bpemb/default.nix
index 0d8941d00277..ab6d5357e53b 100644
--- a/pkgs/development/python-modules/bpemb/default.nix
+++ b/pkgs/development/python-modules/bpemb/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 
 , setuptools
 
@@ -14,24 +13,16 @@
 
 buildPythonPackage {
   pname = "bpemb";
-  version = "0.3.2";
+  version = "0.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bheinzerling";
     repo = "bpemb";
-    rev = "c806757255706ad2f63870c06290cb985543db3e";
-    hash = "sha256-ssQlGeBZfPy0zOkb2h7QUHVKfrInDNW/UnKQEdpGmf4=";
+    rev = "ec85774945ca76dd93c1d9b4af2090e80c5779dc";
+    hash = "sha256-nVaMXb5TBhO/vWE8AYAA3P9dSPI8O+rmzFvbEj8VEkE=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "make-content-header-check-more-robust.patch";
-      url = "https://github.com/bheinzerling/bpemb/commit/52ceabf4ca8bde1030be43f71f1f3cb292f4beca.patch";
-      hash = "sha256-kxyB0pToz78VAEKJvxe93mYxX58/5NxKUrx6jAGAy6s=";
-    })
-  ];
-
   build-system = [
     setuptools
   ];
