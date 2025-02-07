From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.docling*: relax typer dependency
Date: Fri, 07 Feb 2025 01:39:38 +0000
Message-ID: <379970.patch.c331640d4aae@nixpkgs.nixlore.dev>
In-Reply-To: <379970@nixpkgs.nixlore.dev>
References: <379970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379970/commits/c331640d4aae91bede269c77dfdb3b00aa9a55ca
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was recently bumped to 0.15.1, and produced a failure:

typer<0.13.0,>=0.12.5 not satisfied by version 0.15.1

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/docling-core/default.nix | 1 +
 pkgs/development/python-modules/docling/default.nix      | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index 0a29b1402a78..ec67a4dddbef 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -53,6 +53,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "pillow"
+    "typer"
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index 2b4da1b58523..fee19768aedf 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -91,6 +91,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "pillow"
+    "typer"
   ];
 
   optional-dependencies = {
