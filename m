From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-colorful: refactor
Date: Wed, 27 Nov 2024 07:52:58 +0000
Message-ID: <359519.patch.49dcd55e30d8@nixpkgs.nixlore.dev>
In-Reply-To: <359519@nixpkgs.nixlore.dev>
References: <359519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359519/commits/49dcd55e30d8671d8e8ae9ebe621e138d17c4286
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-colorful/default.nix      | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-colorful/default.nix b/pkgs/development/python-modules/django-colorful/default.nix
index 6318cc8d99bd..43bf50fe47e3 100644
--- a/pkgs/development/python-modules/django-colorful/default.nix
+++ b/pkgs/development/python-modules/django-colorful/default.nix
@@ -3,27 +3,32 @@
   buildPythonPackage,
   fetchPypi,
   django,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-colorful";
   version = "1.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "fd246f2fb297ed074dc4349966d33a1c82d0308b7fb0d6ef6e2e76b90cefffb7";
+    hash = "sha256-/SRvL7KX7QdNxDSZZtM6HILQMIt/sNbvbi52uQzv/7c=";
   };
 
+  build-system = [ setuptools ];
+
+  buildInputs = [ django ];
+
   # Tests aren't run
   doCheck = false;
 
-  # Requires Django >= 1.8
-  buildInputs = [ django ];
+  pythonImportsCheck = [ "colorful" ];
 
   meta = with lib; {
     description = "Django extension that provides database and form color fields";
     homepage = "https://github.com/charettes/django-colorful";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
