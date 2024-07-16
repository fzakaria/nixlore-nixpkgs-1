From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.django-haystack: propagate packaging
Date: Tue, 16 Jul 2024 13:09:47 +0000
Message-ID: <327648.patch.123686fe6ef5@nixpkgs.nixlore.dev>
In-Reply-To: <327648@nixpkgs.nixlore.dev>
References: <327648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327648/commits/123686fe6ef5d440df6a227419111f312426c0bc
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	  File "/nix/store/155049nzby4i67hh6k8s4m72d3s4zb3j-python3-3.11.9-env/lib/python3.11/site-packages/haystack/__init__.py", line 5, in <module>
	    from packaging.version import Version
	ModuleNotFoundError: No module named 'packaging'

Fixes: 6abc2f4548c0 ("python3Packages.django-haystack: 3.2.1 -> 3.3.0")
---
 pkgs/development/python-modules/django-haystack/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/django-haystack/default.nix b/pkgs/development/python-modules/django-haystack/default.nix
index 8b49b0014b92..122df1713ddc 100644
--- a/pkgs/development/python-modules/django-haystack/default.nix
+++ b/pkgs/development/python-modules/django-haystack/default.nix
@@ -10,6 +10,7 @@
 
   # dependencies
   django,
+  packaging,
 
   # tests
   elasticsearch,
@@ -39,6 +40,7 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [ django ];
+  propagatedBuildInputs = [ packaging ];
 
   optional-dependencies = {
     elasticsearch = [ elasticsearch ];
