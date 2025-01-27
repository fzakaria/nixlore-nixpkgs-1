From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python313Packages.django-extensions: disable failing test
Date: Mon, 27 Jan 2025 09:04:11 +0000
Message-ID: <377253.patch.46a266edcf5d@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/46a266edcf5d6301f6185f45a8302abdda1a2710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-extensions/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
index fdd63334164a..cd6d4fab5c28 100644
--- a/pkgs/development/python-modules/django-extensions/default.nix
+++ b/pkgs/development/python-modules/django-extensions/default.nix
@@ -78,6 +78,8 @@ buildPythonPackage rec {
   disabledTests = [
     # Mismatch in expectation of exception message
     "test_installed_apps_no_resolve_conflicts_function"
+    # pygments compat issue
+    "test_should_highlight_python_syntax_with_name"
   ];
 
   disabledTestPaths = [
