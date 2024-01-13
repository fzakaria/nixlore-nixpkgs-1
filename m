From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jinja2: add some key reverse-dependencies to passthru.tests
Date: Sat, 13 Jan 2024 17:16:20 +0000
Message-ID: <280770.patch.48bfc152dc91@nixpkgs.nixlore.dev>
In-Reply-To: <280770@nixpkgs.nixlore.dev>
References: <280770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280770/commits/48bfc152dc91cd94d96a8caf934d33e7e00c6086
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jinja2/default.nix         | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
index 1c260e37c7b0..37ff0dd80af2 100644
--- a/pkgs/development/python-modules/jinja2/default.nix
+++ b/pkgs/development/python-modules/jinja2/default.nix
@@ -12,6 +12,22 @@
 , setuptools
 , sphinxcontrib-log-cabinet
 , sphinx-issues
+
+# for passthru.tests
+, aiohttp-jinja2
+, ansible
+, datasette
+, django-jinja
+, flask
+, j2cli
+, jinja2-ansible-filters
+, jinja2-git
+, jinja2-pluralize
+, jinja2-time
+, pyramid-jinja2
+, sphinx-jinja
+, starlette
+, staticjinja
 }:
 
 buildPythonPackage rec {
@@ -75,6 +91,24 @@ buildPythonPackage rec {
     inherit (python) pythonVersion;
     inherit meta;
   };
+  passthru.tests = {
+    inherit
+      aiohttp-jinja2
+      ansible
+      datasette
+      django-jinja
+      flask
+      j2cli
+      jinja2-ansible-filters
+      jinja2-git
+      jinja2-pluralize
+      jinja2-time
+      pyramid-jinja2
+      sphinx-jinja
+      starlette
+      staticjinja
+    ;
+  };
 
   meta = with lib; {
     changelog = "https://github.com/pallets/jinja/blob/${version}/CHANGES.rst";
