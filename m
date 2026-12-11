From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.django-cms: 5.0.6 -> 5.1.3
Date: Fri, 11 Dec 2026 15:09:02 +0000
Message-ID: <600849.patch.a1b79390d1cd@nixpkgs.nixlore.dev>
In-Reply-To: <600849@nixpkgs.nixlore.dev>
References: <600849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600849/commits/a1b79390d1cddbebc67e4cd0807b7f349015bf7e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211150902.mIGIuLl_dCzjY0986wDPqflOmHeeP-avnnVR1y_9K28@z>

Pin django-treebeard to 5.3.1 because django-cms requires
django-treebeard<6. Treebeard 7 fails django-cms's manager
setup (PageManager does not subclass MP_NodeManager).

Assisted-by: OpenCode with SubQ Savant 1.4
---
 .../python-modules/django-cms/default.nix     | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-cms/default.nix b/pkgs/development/python-modules/django-cms/default.nix
index 6c1adec9ab8b..92f979406655 100644
--- a/pkgs/development/python-modules/django-cms/default.nix
+++ b/pkgs/development/python-modules/django-cms/default.nix
@@ -16,27 +16,40 @@
   django-cms,
   gettext,
   iptools,
+  setuptools-scm,
 }:
 
+let
+  # django-cms requires django-treebeard<6
+  django-treebeard' = django-treebeard.overridePythonAttrs (old: {
+    version = "5.3.1";
+    src = old.src.override {
+      hash = "sha256-s2s/cN1daeST9YxvjwJSH4mbT/gg5/J3n4F6g+S15Rc=";
+    };
+  });
+in
 buildPythonPackage rec {
   pname = "django-cms";
-  version = "5.0.6";
+  version = "5.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-cms";
     repo = "django-cms";
     tag = version;
-    hash = "sha256-pYxIW/GGBIKzsQs2QJiRkScDPzSf3YXC+HkDsfAgg/w=";
+    hash = "sha256-CIP1tlo4dtbWiBYbw6PYCTGwC0s2kPp9XZSv9jCg/pA=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     django
     django-classy-tags
     django-formtools
-    django-treebeard
+    django-treebeard'
     django-sekizai
     djangocms-admin-style
   ];
