From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-hosts: 1.0.6 -> 1.0.7
Date: Sun, 11 Aug 2024 10:56:24 +0000
Message-ID: <333893.patch.67caa7f8fd40@nixpkgs.nixlore.dev>
In-Reply-To: <333893@nixpkgs.nixlore.dev>
References: <333893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333893/commits/67caa7f8fd404fca055388325f5daa7d4b7b2f5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jonhadfield/python-hosts/blob/1.0.7/CHANGELOG.md
---
 .../python-modules/python-hosts/default.nix     | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/python-hosts/default.nix b/pkgs/development/python-modules/python-hosts/default.nix
index b8c54f2e330f..0f582e760250 100644
--- a/pkgs/development/python-modules/python-hosts/default.nix
+++ b/pkgs/development/python-modules/python-hosts/default.nix
@@ -10,25 +10,18 @@
 
 buildPythonPackage rec {
   pname = "python-hosts";
-  version = "1.0.6";
+  version = "1.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-LfWfBzJ3UyArcHxrIUDsIa8pIr1WkUikf6F6v+IVLG4=";
+    pname = "python_hosts";
+    inherit version;
+    hash = "sha256-TFaZHiL2v/woCWgz3nh/kjUOhbfN1ghnBnJcVcTwSrk=";
   };
 
-  # win_inet_pton is required for Windows support
-  prePatch = ''
-    substituteInPlace setup.py \
-      --replace "install_requires=['win_inet_pton']," ""
-    substituteInPlace python_hosts/utils.py \
-      --replace "import win_inet_pton" ""
-  '';
-
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     pyyaml
