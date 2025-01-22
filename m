From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.selenium: 4.27.1 -> 4.28.0
Date: Wed, 22 Jan 2025 15:10:14 +0000
Message-ID: <375859.patch.2d954bd0df5d@nixpkgs.nixlore.dev>
In-Reply-To: <375859@nixpkgs.nixlore.dev>
References: <375859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375859/commits/2d954bd0df5db4a4246ad83fc35629ceea35b71d
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/selenium/default.nix       |  6 +--
 .../dont-build-the-selenium-manager.patch     | 44 -------------------
 2 files changed, 3 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
index c596ec3b40c6..5e919032be61 100644
--- a/pkgs/development/python-modules/selenium/default.nix
+++ b/pkgs/development/python-modules/selenium/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "selenium";
-  version = "4.27.1";
+  version = "4.28.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -29,8 +29,8 @@ buildPythonPackage rec {
     owner = "SeleniumHQ";
     repo = "selenium";
     # check if there is a newer tag with or without -python suffix
-    tag = "selenium-${version}-python";
-    hash = "sha256-XpTfZCERA2SmLOj6dcERVJ47K0gFhdXMTl9VCeE6eD8=";
+    tag = "selenium-${version}";
+    hash = "sha256-b5xwuZ4lcwLbGhJuEmHYrFXoaTW/M0ABdK3dvbpj8oM=";
   };
 
   patches = [ ./dont-build-the-selenium-manager.patch ];
diff --git a/pkgs/development/python-modules/selenium/dont-build-the-selenium-manager.patch b/pkgs/development/python-modules/selenium/dont-build-the-selenium-manager.patch
index 4654e00b4919..6b9f64d36df1 100644
--- a/pkgs/development/python-modules/selenium/dont-build-the-selenium-manager.patch
+++ b/pkgs/development/python-modules/selenium/dont-build-the-selenium-manager.patch
@@ -9,47 +9,3 @@ index e99a03cd5d..1061adbdf5 100644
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
--
--setup_args = {
--    'cmdclass': {'install': install},
--    'rust_extensions': [
--        RustExtension(
--            {"selenium-manager": "selenium.webdriver.common.selenium-manager"},
--            binding=Binding.Exec
--        )
--    ],
--}
--
--setup(**setup_args)
