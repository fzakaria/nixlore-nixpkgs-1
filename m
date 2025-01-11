From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.construct-typing: disable faling tests on Python 3.13
Date: Sat, 11 Jan 2025 20:50:41 +0000
Message-ID: <373030.patch.66e1128445e5@nixpkgs.nixlore.dev>
In-Reply-To: <373030@nixpkgs.nixlore.dev>
References: <373030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373030/commits/66e1128445e59bfb90d53f5dd1b45434633403f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/construct-typing/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/construct-typing/default.nix b/pkgs/development/python-modules/construct-typing/default.nix
index 2d5ecf5dde58..7253c51d6978 100644
--- a/pkgs/development/python-modules/construct-typing/default.nix
+++ b/pkgs/development/python-modules/construct-typing/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  pythonAtLeast,
   construct,
   typing-extensions,
   arrow,
@@ -46,11 +47,17 @@ buildPythonPackage rec {
     ruamel-yaml
   ];
 
-  disabledTests = [
-    # tests fail with construct>=2.10.70
-    "test_bitsinteger"
-    "test_bytesinteger"
-  ];
+  disabledTests =
+    [
+      # tests fail with construct>=2.10.70
+      "test_bitsinteger"
+      "test_bytesinteger"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # https://github.com/timrid/construct-typing/issues/31
+      "test_tenum_docstring"
+      "test_tenum_flags_docstring"
+    ];
 
   meta = {
     changelog = "https://github.com/timrid/construct-typing/releases/tag/v${version}";
