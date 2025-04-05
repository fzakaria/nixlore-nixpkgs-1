From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.dist-meta: fix hatch to be in build-system
Date: Sat, 05 Apr 2025 11:32:32 +0000
Message-ID: <396303.patch.1ee4ee9b1251@nixpkgs.nixlore.dev>
In-Reply-To: <396303@nixpkgs.nixlore.dev>
References: <396303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396303/commits/1ee4ee9b1251124f37f5c36d82703cf9f26ca0ce
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dist-meta/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dist-meta/default.nix b/pkgs/development/python-modules/dist-meta/default.nix
index f13ee43c6e11..ceb9b013a470 100644
--- a/pkgs/development/python-modules/dist-meta/default.nix
+++ b/pkgs/development/python-modules/dist-meta/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  setuptools,
   domdf-python-tools,
   handy-archives,
   hatchling,
@@ -20,13 +19,14 @@ buildPythonPackage rec {
     hash = "sha256-+hbr1VdHRKCVlqs0IIOhHXIJ2NBc8yiR0cmFvn7Ay9c=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatchling
+    hatch-requirements-txt
+  ];
 
   dependencies = [
     domdf-python-tools
     handy-archives
-    hatchling
-    hatch-requirements-txt
     packaging
   ];
 
