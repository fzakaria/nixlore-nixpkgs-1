From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.nicegui: 2.9.1 -> 2.11.1
Date: Fri, 21 Feb 2025 12:46:43 +0000
Message-ID: <383925.patch.0fa29d7639d3@nixpkgs.nixlore.dev>
In-Reply-To: <383925@nixpkgs.nixlore.dev>
References: <383925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383925/commits/0fa29d7639d3268833562efda7d6b864c8019503
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zauberzeug/nicegui/compare/refs/tags/v2.9.1...v2.11.1

Changelog: https://github.com/zauberzeug/nicegui/releases/tag/v2.11.1
---
 pkgs/development/python-modules/nicegui/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index 1b29a044d27d..064cf5445b08 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage rec {
   pname = "nicegui";
-  version = "2.9.1";
+  version = "2.11.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -49,14 +49,9 @@ buildPythonPackage rec {
     owner = "zauberzeug";
     repo = "nicegui";
     tag = "v${version}";
-    hash = "sha256-PrY+jNA+OYtFzyuRzUckZZntsQg/eovkEfPPO1PX/18=";
+    hash = "sha256-U7S4JQ92H0SYEpMsMw5inioO6ayQ1/NDA7vnvR4i7Mk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools>=30.3.0",' ""
-  '';
-
   build-system = [
     poetry-core
     setuptools
