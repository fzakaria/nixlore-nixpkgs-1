From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python311Packages.celery-singleton: migrate to pytest-cov-stub
Date: Tue, 06 Aug 2024 22:06:34 +0000
Message-ID: <332843.patch.5d77379776a6@nixpkgs.nixlore.dev>
In-Reply-To: <332843@nixpkgs.nixlore.dev>
References: <332843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332843/commits/5d77379776a69bc0ef3b42c06a3f95f92893fb4b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/celery-singleton/default.nix          | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/celery-singleton/default.nix b/pkgs/development/python-modules/celery-singleton/default.nix
index 10b1bfc05063..de011ca70d0b 100644
--- a/pkgs/development/python-modules/celery-singleton/default.nix
+++ b/pkgs/development/python-modules/celery-singleton/default.nix
@@ -8,6 +8,7 @@
   redis,
   pytestCheckHook,
   pytest-celery,
+  pytest-cov-stub,
 }:
 
 buildPythonPackage rec {
@@ -22,13 +23,6 @@ buildPythonPackage rec {
     hash = "sha256-fHlakxxjYIADELZdxIj6rvsZ/+1QfnKvAg3w5cdzvDc=";
   };
 
-  postPatch = ''
-    # Disable coverage reporting in tests
-    substituteInPlace setup.cfg \
-      --replace "--cov" "" \
-      --replace "--no-cov-on-fail" ""
-  '';
-
   patches = [
     # chore(poetry): use poetry-core
     # https://github.com/steinitzu/celery-singleton/pull/54
@@ -49,6 +43,7 @@ buildPythonPackage rec {
   checkInputs = [
     pytestCheckHook
     pytest-celery
+    pytest-cov-stub
   ];
 
   pytestFlagsArray = [ "tests" ];
