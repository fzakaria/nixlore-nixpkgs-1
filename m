From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] python313Packages.aiosonic: migrate to pytest-cov-stub
Date: Fri, 21 Feb 2025 18:22:22 +0000
Message-ID: <384002.patch.92478b0292b7@nixpkgs.nixlore.dev>
In-Reply-To: <384002@nixpkgs.nixlore.dev>
References: <384002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384002/commits/92478b0292b766fefc6a753ad97f943076c2d5f1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosonic/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
index 739daea01132..29c7ad646fa3 100644
--- a/pkgs/development/python-modules/aiosonic/default.nix
+++ b/pkgs/development/python-modules/aiosonic/default.nix
@@ -18,6 +18,7 @@
   proxy-py,
   pytest-aiohttp,
   pytest-asyncio,
+  pytest-cov-stub,
   pytest-django,
   pytest-mock,
   pytest-sugar,
@@ -51,8 +52,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pytest.ini --replace-fail \
-      "addopts = --black --cov=aiosonic --cov-report term --cov-report html --doctest-modules" \
-      "addopts = --doctest-modules"
+      "addopts = --black " \
+      "addopts = "
   '';
 
   build-system = [ poetry-core ];
@@ -74,6 +75,7 @@ buildPythonPackage rec {
     proxy-py
     pytest-aiohttp
     pytest-asyncio
+    pytest-cov-stub
     pytest-django
     pytest-mock
     pytest-sugar
