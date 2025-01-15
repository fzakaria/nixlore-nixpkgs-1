From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.liblarch: cleanup
Date: Wed, 15 Jan 2025 17:35:21 +0000
Message-ID: <374113.patch.e099e0b5d80e@nixpkgs.nixlore.dev>
In-Reply-To: <374113@nixpkgs.nixlore.dev>
References: <374113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374113/commits/e099e0b5d80e1f3fe139584f3f0d3e6610fc8aea
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/liblarch/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/liblarch/default.nix b/pkgs/development/python-modules/liblarch/default.nix
index 4dae337ca1f2..65e4c578dff9 100644
--- a/pkgs/development/python-modules/liblarch/default.nix
+++ b/pkgs/development/python-modules/liblarch/default.nix
@@ -8,13 +8,15 @@
   gtk3,
   pythonOlder,
   pytest,
+  setuptools,
 }:
 
 buildPythonPackage rec {
-  version = "3.2.0";
-  format = "setuptools";
   pname = "liblarch";
-  disabled = pythonOlder "3.5.0";
+  version = "3.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "getting-things-gnome";
@@ -23,6 +25,10 @@ buildPythonPackage rec {
     hash = "sha256-A2qChe2z6rAhjRVX5VoHQitebf/nMATdVZQgtlquuYg=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
     gobject-introspection # for setup hook
     gtk3
