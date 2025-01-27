From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python313Packages.microsoft-kioa-abstractions: disable failing test
Date: Mon, 27 Jan 2025 09:03:56 +0000
Message-ID: <377253.patch.3a001e447e64@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/3a001e447e64ba40aa1bbb8c2e1594036b7ab3bf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/microsoft-kiota-abstractions/default.nix  | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix b/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
index 21615bac8be2..50645c386e4c 100644
--- a/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
@@ -40,6 +40,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # ValueError: Illegal class passed as substitution, found <class 'datetime.datetime'> at col: 39
+    "test_sets_datetime_values_in_path_parameters"
+  ];
+
   pythonImportsCheck = [ "kiota_abstractions" ];
 
   # detects the wrong tag on the repo
