From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyproject-parser: specify optional-dependencies
Date: Sun, 09 Feb 2025 00:16:57 +0000
Message-ID: <380497.patch.1f2234d6c868@nixpkgs.nixlore.dev>
In-Reply-To: <380497@nixpkgs.nixlore.dev>
References: <380497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380497/commits/1f2234d6c8684c6a57e146807a1cf4bc49365ef5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyproject-parser/default.nix              | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/python-modules/pyproject-parser/default.nix b/pkgs/development/python-modules/pyproject-parser/default.nix
index a3b6ca4b0319..4e8b54aa045a 100644
--- a/pkgs/development/python-modules/pyproject-parser/default.nix
+++ b/pkgs/development/python-modules/pyproject-parser/default.nix
@@ -5,10 +5,15 @@
   setuptools,
   apeye-core,
   attrs,
+  click,
+  consolekit,
+  docutils,
   dom-toml,
   domdf-python-tools,
   natsort,
   packaging,
+  readme-renderer,
+  sdjson,
   shippinglabel,
   typing-extensions,
 }:
@@ -34,6 +39,20 @@ buildPythonPackage rec {
     shippinglabel
     typing-extensions
   ];
+
+  optional-dependencies = {
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
+    cli = [
+      click
+      consolekit
+      sdjson
+    ];
+    readme = [
+      docutils
+      readme-renderer
+    ] ++ readme-renderer.optional-dependencies.md;
+  };
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
