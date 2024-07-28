From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gixy: add pytest migration patch
Date: Sun, 28 Jul 2024 22:49:37 +0000
Message-ID: <330741.patch.6bd2c7576ab9@nixpkgs.nixlore.dev>
In-Reply-To: <330741@nixpkgs.nixlore.dev>
References: <330741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330741/commits/6bd2c7576ab97dffc4c0442c24efd7e40618c459
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/gixy/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
index f998818d68a2..8d0fe24098f8 100644
--- a/pkgs/tools/admin/gixy/default.nix
+++ b/pkgs/tools/admin/gixy/default.nix
@@ -1,11 +1,12 @@
 {
   lib,
   fetchFromGitHub,
-  python311,
+  fetchpatch2,
+  python3,
 }:
 
 let
-  python = python311.override {
+  python = python3.override {
     packageOverrides = self: super: {
       pyparsing = super.pyparsing.overridePythonAttrs rec {
         version = "2.4.7";
@@ -33,6 +34,15 @@ python.pkgs.buildPythonApplication rec {
     sha256 = "14arz3fjidb8z37m08xcpih1391varj8s0v3gri79z3qb4zq5k6b";
   };
 
+  patches = [
+    # Migrate tests to pytest
+    # https://github.com/yandex/gixy/pull/146
+    (fetchpatch2 {
+      url = "https://github.com/yandex/gixy/compare/6f68624a7540ee51316651bda656894dc14c9a3e...b1c6899b3733b619c244368f0121a01be028e8c2.patch";
+      hash = "sha256-6VUF2eQ2Haat/yk8I5qIXhHdG9zLQgEXJMLfe25OKEo=";
+    })
+  ];
+
   build-system = [ python.pkgs.setuptools ];
 
   dependencies = with python.pkgs; [
@@ -43,7 +53,7 @@ python.pkgs.buildPythonApplication rec {
     six
   ];
 
-  nativeCheckInputs = [ python.pkgs.nose3 ];
+  nativeCheckInputs = [ python.pkgs.pytestCheckHook ];
 
   pythonRemoveDeps = [ "argparse" ];
 
