From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.selenium: 4.27.1 -> 4.28.1
Date: Sun, 26 Jan 2025 04:30:04 +0000
Message-ID: <376880.patch.f5a30bf2c37f@nixpkgs.nixlore.dev>
In-Reply-To: <376880@nixpkgs.nixlore.dev>
References: <376880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376880/commits/f5a30bf2c37f88d8efad820ec3673acd5982df4a
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/selenium/default.nix       |  6 +-
 .../dont-build-the-selenium-manager.patch     | 55 ++++---------------
 2 files changed, 15 insertions(+), 46 deletions(-)

diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
index c596ec3b40c6..4325bfa75b65 100644
--- a/pkgs/development/python-modules/selenium/default.nix
+++ b/pkgs/development/python-modules/selenium/default.nix
@@ -20,17 +20,17 @@
 
 buildPythonPackage rec {
   pname = "selenium";
-  version = "4.27.1";
+  version = "4.28.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "SeleniumHQ";
     repo = "selenium";
     # check if there is a newer tag with or without -python suffix
     tag = "selenium-${version}-python";
-    hash = "sha256-XpTfZCERA2SmLOj6dcERVJ47K0gFhdXMTl9VCeE6eD8=";
+    hash = "sha256-1MmvngJO9l52qKJ7MTFe8mXabaGTjByR6k3xMVrDouA=";
   };
 
   patches = [ ./dont-build-the-selenium-manager.patch ];
diff --git a/pkgs/development/python-modules/selenium/dont-build-the-selenium-manager.patch b/pkgs/development/python-modules/selenium/dont-build-the-selenium-manager.patch
index 4654e00b4919..ddb5d9881acc 100644
--- a/pkgs/development/python-modules/selenium/dont-build-the-selenium-manager.patch
+++ b/pkgs/development/python-modules/selenium/dont-build-the-selenium-manager.patch
@@ -1,5 +1,5 @@
 diff --git a/py/pyproject.toml b/py/pyproject.toml
-index e99a03cd5d..1061adbdf5 100644
+index 2e5edb61d5..f95515810e 100644
 --- a/py/pyproject.toml
 +++ b/py/pyproject.toml
 @@ -1,5 +1,5 @@
@@ -9,47 +9,16 @@ index e99a03cd5d..1061adbdf5 100644
  build-backend = "setuptools.build_meta"
  
  [project]
-diff --git a/py/setup.py b/py/setup.py
-deleted file mode 100755
-index 0f93e33f0e..0000000000
---- a/py/setup.py
-+++ /dev/null
-@@ -1,38 +0,0 @@
--# Licensed to the Software Freedom Conservancy (SFC) under one
--# or more contributor license agreements.  See the NOTICE file
--# distributed with this work for additional information
--# regarding copyright ownership.  The SFC licenses this file
--# to you under the Apache License, Version 2.0 (the
--# "License"); you may not use this file except in compliance
--# with the License.  You may obtain a copy of the License at
--#
--#   http://www.apache.org/licenses/LICENSE-2.0
--#
--# Unless required by applicable law or agreed to in writing,
--# software distributed under the License is distributed on an
--# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
--# KIND, either express or implied.  See the License for the
--# specific language governing permissions and limitations
--# under the License.
--
--from distutils.command.install import INSTALL_SCHEMES
--from os.path import dirname, join, abspath
--from setuptools import setup
--from setuptools.command.install import install
--from setuptools_rust import Binding, RustExtension
--
--
--for scheme in INSTALL_SCHEMES.values():
--    scheme['data'] = scheme['purelib']
+@@ -43,12 +43,6 @@ exclude = ["test*"]
+ namespaces = true
+ # include-package-data is `true` by default in pyproject.toml
+ 
+-[[tool.setuptools-rust.ext-modules]]
+-target = "selenium.webdriver.common.selenium-manager"
 -
--setup_args = {
--    'cmdclass': {'install': install},
--    'rust_extensions': [
--        RustExtension(
--            {"selenium-manager": "selenium.webdriver.common.selenium-manager"},
--            binding=Binding.Exec
--        )
--    ],
--}
+-[[tool.setuptools-rust.bins]]
+-target = "selenium.webdriver.common.selenium-manager"
 -
--setup(**setup_args)
+ [project.urls]
+ Repository = "https://github.com/SeleniumHQ/selenium/"
+ BugTracker = "https://github.com/SeleniumHQ/selenium/issues"
