From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/99] python313Packages.nplusone: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:18 +0000
Message-ID: <413119.patch.97105f148532@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/97105f148532dfc1a11f12e54422de1ee169ef76
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nplusone/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nplusone/default.nix b/pkgs/development/python-modules/nplusone/default.nix
index 76b22857f172..5ddd76f88333 100644
--- a/pkgs/development/python-modules/nplusone/default.nix
+++ b/pkgs/development/python-modules/nplusone/default.nix
@@ -11,6 +11,7 @@
   peewee,
   pytest-django,
   pytestCheckHook,
+  pytest-cov-stub,
   six,
   sqlalchemy,
   webtest,
@@ -41,6 +42,7 @@ buildPythonPackage rec {
     peewee
     pytest-django
     pytestCheckHook
+    pytest-cov-stub
     sqlalchemy
     webtest
   ];
@@ -55,8 +57,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pytest.ini \
-      --replace "python_paths" "pythonpath" \
-      --replace "--cov nplusone --cov-report term-missing" ""
+      --replace "python_paths" "pythonpath"
   '';
 
   disabledTests = [
