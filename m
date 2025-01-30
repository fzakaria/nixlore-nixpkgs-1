From: "Morgan Lokhorst" <chaos95@chaos95.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poetryPlugins.poetry-plugin-shell: Fix tests on darwin
Date: Thu, 30 Jan 2025 02:19:58 +0000
Message-ID: <377874.patch.379d03c04390@nixpkgs.nixlore.dev>
In-Reply-To: <377874@nixpkgs.nixlore.dev>
References: <377874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377874/commits/379d03c043901e5fdfc0a4e1d21d4f49ef6b75bc
X-GitHub-Login: chaos95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for #281369 that was added in #281397 was not brought across when poetry-plugin-shell was split out from poetry with the update to poetry 2.0.0.
---
 .../po/poetry/plugins/poetry-plugin-shell.nix    | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-shell.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-shell.nix
index 68526526ce86..a3eb42a24dc9 100644
--- a/pkgs/by-name/po/poetry/plugins/poetry-plugin-shell.nix
+++ b/pkgs/by-name/po/poetry/plugins/poetry-plugin-shell.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  stdenv,
   pexpect,
   poetry,
   poetry-core,
@@ -9,6 +10,7 @@
   pytest-xdist,
   pytestCheckHook,
   shellingham,
+  darwin,
 }:
 
 buildPythonPackage rec {
@@ -34,11 +36,15 @@ buildPythonPackage rec {
     shellingham
   ];
 
-  nativeCheckInputs = [
-    pytest-mock
-    pytest-xdist
-    pytestCheckHook
-  ];
+  nativeCheckInputs =
+    [
+      pytest-mock
+      pytest-xdist
+      pytestCheckHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.ps
+    ];
 
   meta = {
     changelog = "https://github.com/python-poetry/poetry-plugin-shell/blob/${src.tag}/CHANGELOG.md";
