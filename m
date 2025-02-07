From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.fastexcel: remove useless dependency typing-extensions
Date: Fri, 07 Feb 2025 10:41:56 +0000
Message-ID: <380049.patch.c366c45b3d61@nixpkgs.nixlore.dev>
In-Reply-To: <380049@nixpkgs.nixlore.dev>
References: <380049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380049/commits/c366c45b3d611a9397f978e27208a0a05ce48041
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/fastexcel/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/fastexcel/default.nix b/pkgs/development/python-modules/fastexcel/default.nix
index 7eb217114bd6..5d7714430c39 100644
--- a/pkgs/development/python-modules/fastexcel/default.nix
+++ b/pkgs/development/python-modules/fastexcel/default.nix
@@ -10,8 +10,6 @@
 
   # dependencies
   pyarrow,
-  pythonOlder,
-  typing-extensions,
 
   # optional-dependencies
   pandas,
@@ -46,13 +44,9 @@ buildPythonPackage rec {
     rustc
   ];
 
-  dependencies =
-    [
-      pyarrow
-    ]
-    ++ lib.optionals (pythonOlder "3.9") [
-      typing-extensions
-    ];
+  dependencies = [
+    pyarrow
+  ];
 
   optional-dependencies = {
     pandas = [
