From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.djangorestframework-stubs: remove coreapi dependency
Date: Mon, 21 Oct 2024 07:38:19 +0000
Message-ID: <350172.patch.532244a99b14@nixpkgs.nixlore.dev>
In-Reply-To: <350172@nixpkgs.nixlore.dev>
References: <350172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350172/commits/532244a99b14e301f7110915f28fe33f5a3a6561
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using coreapi with the main package is deprecated by upstream:
https://github.com/encode/django-rest-framework/pull/7519
---
 .../python-modules/djangorestframework-stubs/default.nix        | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework-stubs/default.nix b/pkgs/development/python-modules/djangorestframework-stubs/default.nix
index 826bb862248c..69b32f088034 100644
--- a/pkgs/development/python-modules/djangorestframework-stubs/default.nix
+++ b/pkgs/development/python-modules/djangorestframework-stubs/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   mypy,
   py,
-  coreapi,
   pytest-mypy-plugins,
   pytestCheckHook,
   pythonOlder,
@@ -43,7 +42,6 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     compatible-mypy = [ mypy ] ++ django-stubs.optional-dependencies.compatible-mypy;
-    coreapi = [ coreapi ];
     markdown = [ types-markdown ];
   };
 
