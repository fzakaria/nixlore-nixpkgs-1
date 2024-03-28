From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django_5: remove failing patch...
Date: Thu, 28 Mar 2024 23:03:08 +0000
Message-ID: <299861.patch.36fc0a404869@nixpkgs.nixlore.dev>
In-Reply-To: <299861@nixpkgs.nixlore.dev>
References: <299861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299861/commits/36fc0a404869deca457bb43ab1e381cd83b181ed
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...because it was upstreamed and is included in 5.0.3,
so that ´patch´ fails with
> Reversed (or previously applied) patch detected!
which means that django_5 does not build on current master.

Comments in https://github.com/NixOS/nixpkgs/pull/293227
suggests that another error during the test run might have
shadowed this on.
---
 pkgs/development/python-modules/django/5.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/django/5.nix b/pkgs/development/python-modules/django/5.nix
index 7bbc36f27af8..13922ed78e85 100644
--- a/pkgs/development/python-modules/django/5.nix
+++ b/pkgs/development/python-modules/django/5.nix
@@ -63,12 +63,6 @@ buildPythonPackage rec {
     ./django_5_tests_pythonpath.patch
     # disable test that excpects timezone issues
     ./django_5_disable_failing_tests.patch
-
-    (fetchpatch2 {
-      # fix test on 3.12; https://github.com/django/django/pull/17843
-      url = "https://github.com/django/django/commit/bc8471f0aac8f0c215b9471b594d159783bac19b.patch";
-      hash = "sha256-g1T9b73rmQ0uk1lB+iQy1XwK3Qin3mf5wpRsyYISJaw=";
-    })
   ] ++ lib.optionals withGdal [
     (substituteAll {
       src = ./django_5_set_geos_gdal_lib.patch;
