From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.shippinglabel: fix build
Date: Sat, 05 Apr 2025 09:30:05 +0000
Message-ID: <396272.patch.245ad604c43c@nixpkgs.nixlore.dev>
In-Reply-To: <396272@nixpkgs.nixlore.dev>
References: <396272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396272/commits/245ad604c43c2f8ee895d8c6e52a6f96a4145ca3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/shippinglabel/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/shippinglabel/default.nix b/pkgs/development/python-modules/shippinglabel/default.nix
index b4e8e18e44e0..fa4633ad5371 100644
--- a/pkgs/development/python-modules/shippinglabel/default.nix
+++ b/pkgs/development/python-modules/shippinglabel/default.nix
@@ -6,6 +6,8 @@
   dist-meta,
   dom-toml,
   domdf-python-tools,
+  hatchling,
+  hatch-requirements-txt,
   packaging,
   typing-extensions,
 }:
@@ -27,13 +29,10 @@ buildPythonPackage rec {
     domdf-python-tools
     packaging
     typing-extensions
+    hatchling
+    hatch-requirements-txt
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
-  '';
-
   meta = {
     description = "Utilities for handling packages.";
     homepage = "https://github.com/domdfcoding/shippinglabel";
