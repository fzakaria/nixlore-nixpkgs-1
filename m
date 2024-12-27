From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] flet: fmt
Date: Fri, 27 Dec 2024 17:59:18 +0000
Message-ID: <368599.patch.af97bd22a180@nixpkgs.nixlore.dev>
In-Reply-To: <368599@nixpkgs.nixlore.dev>
References: <368599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368599/commits/af97bd22a180f6f7dc0ec60445626eb2440c157a
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/flet-cli/default.nix          |  5 ++++-
 .../python-modules/flet-web/default.nix          |  6 +++++-
 pkgs/development/python-modules/flet/default.nix | 16 ++++++++--------
 3 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/flet-cli/default.nix b/pkgs/development/python-modules/flet-cli/default.nix
index 735d8308720d..bade81dbaada 100644
--- a/pkgs/development/python-modules/flet-cli/default.nix
+++ b/pkgs/development/python-modules/flet-cli/default.nix
@@ -32,7 +32,10 @@ buildPythonPackage rec {
     watchdog
   ];
 
-  pythonRelaxDeps = [ "qrcode" "watchdog" ];
+  pythonRelaxDeps = [
+    "qrcode"
+    "watchdog"
+  ];
 
   makeWrapperArgs = [
     "--prefix"
diff --git a/pkgs/development/python-modules/flet-web/default.nix b/pkgs/development/python-modules/flet-web/default.nix
index 96348b8f19e2..65c3dd1ccf6f 100644
--- a/pkgs/development/python-modules/flet-web/default.nix
+++ b/pkgs/development/python-modules/flet-web/default.nix
@@ -21,7 +21,11 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  dependencies = [ flet fastapi uvicorn ];
+  dependencies = [
+    flet
+    fastapi
+    uvicorn
+  ];
 
   pythonImportsCheck = [ "flet_web" ];
 
diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index 794072e8b25c..c7e2775fe153 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -40,19 +40,19 @@ buildPythonPackage rec {
   ];
 
   _flet_version = ''
-  version = "${version}"
-  def update_version():
-    pass
+    version = "${version}"
+    def update_version():
+      pass
   '';
   _flet_utils_pip = ''
-  def install_flet_package(name: str):
-    pass
+    def install_flet_package(name: str):
+      pass
   '';
 
   postPatch = ''
-   # nerf out nagging about pip
-  echo "$_flet_version" > src/flet/version.py
-  echo "$_flet_utils_pip" >> src/flet/utils/pip.py
+     # nerf out nagging about pip
+    echo "$_flet_version" > src/flet/version.py
+    echo "$_flet_utils_pip" >> src/flet/utils/pip.py
   '';
 
   dependencies = [
