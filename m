From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.ncclient: modernize
Date: Thu, 27 Feb 2025 07:21:42 +0000
Message-ID: <385488.patch.757fd84f97fc@nixpkgs.nixlore.dev>
In-Reply-To: <385488@nixpkgs.nixlore.dev>
References: <385488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385488/commits/757fd84f97fcae30b0963020858eae09de2931eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ncclient/default.nix           | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ncclient/default.nix b/pkgs/development/python-modules/ncclient/default.nix
index f43c4cd5e0de..3edf8aa70c36 100644
--- a/pkgs/development/python-modules/ncclient/default.nix
+++ b/pkgs/development/python-modules/ncclient/default.nix
@@ -4,29 +4,32 @@
   fetchFromGitHub,
   lxml,
   paramiko,
+  setuptools,
   pytestCheckHook,
   pythonOlder,
-  six,
 }:
 
 buildPythonPackage rec {
   pname = "ncclient";
   version = "0.6.19";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "ncclient";
+    repo = "ncclient";
     tag = "v${version}";
     hash = "sha256-l2c+8fMXSx6rMUu+lbyABs1G3llZFD4rI4V1Y729OMs=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     paramiko
     lxml
-    six
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
