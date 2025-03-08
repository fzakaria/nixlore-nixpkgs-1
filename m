From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-pwa: update build-system
Date: Sat, 08 Mar 2025 12:01:14 +0000
Message-ID: <388186.patch.9a7887ca6545@nixpkgs.nixlore.dev>
In-Reply-To: <388186@nixpkgs.nixlore.dev>
References: <388186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388186/commits/9a7887ca6545e2713f64af32c4a4bb8b929b7954
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-pwa/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-pwa/default.nix b/pkgs/development/python-modules/django-pwa/default.nix
index 990beca0ce5a..9bf8ddb51e40 100644
--- a/pkgs/development/python-modules/django-pwa/default.nix
+++ b/pkgs/development/python-modules/django-pwa/default.nix
@@ -3,9 +3,10 @@
   buildPythonPackage,
   django,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   python,
   pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -22,9 +23,12 @@ buildPythonPackage rec {
     hash = "sha256-EAjDK3rkjoPw8jyVVZdhMNHmTqr0/ERiMwGMxmVbsls=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
-  propagatedBuildInputs = [ django ];
+  dependencies = [ django ];
 
   pythonImportsCheck = [ "pwa" ];
 
@@ -35,7 +39,7 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    description = "Django app to include a manifest.json and Service Worker instance to enable progressive web app behavoir";
+    description = "Django app to include a manifest.json and Service Worker instance to enable progressive web app behavior";
     homepage = "https://github.com/silviolleite/django-pwa";
     changelog = "https://github.com/silviolleite/django-pwa/releases/tag/${src.tag}";
     license = licenses.mit;
