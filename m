From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-calamine: Fix Darwin build
Date: Mon, 16 Sep 2024 19:44:44 +0000
Message-ID: <342382.patch.a85c622b64b8@nixpkgs.nixlore.dev>
In-Reply-To: <342382@nixpkgs.nixlore.dev>
References: <342382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342382/commits/a85c622b64b8a6afbd95f14190b19c1d77e76014
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-calamine/default.nix         | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-calamine/default.nix b/pkgs/development/python-modules/python-calamine/default.nix
index cd1b405ecba2..8d2a474aec99 100644
--- a/pkgs/development/python-modules/python-calamine/default.nix
+++ b/pkgs/development/python-modules/python-calamine/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   buildPythonPackage,
   cargo,
@@ -9,6 +10,7 @@
   rustc,
   packaging,
   rustPlatform,
+  libiconv,
 }:
 
 buildPythonPackage rec {
@@ -44,7 +46,13 @@ buildPythonPackage rec {
     rustc
   ];
 
-  dependencies = [ packaging ];
+  dependencies =
+    [
+      packaging
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      libiconv
+    ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
