From: "p0lyw0lf" <p0lyw0lf@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tracerite: add missing dep
Date: Thu, 22 May 2025 01:45:10 +0000
Message-ID: <409605.patch.5ce8ed644c81@nixpkgs.nixlore.dev>
In-Reply-To: <409605@nixpkgs.nixlore.dev>
References: <409605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409605/commits/5ce8ed644c81b2b6a8fd93715eeaee33158d86ed
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tracerite/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
index 4f1a67923279..f728f1d62192 100644
--- a/pkgs/development/python-modules/tracerite/default.nix
+++ b/pkgs/development/python-modules/tracerite/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools-scm,
   html5tagger,
+  setuptools,
   python,
   pythonOlder,
 }:
@@ -24,7 +25,10 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ html5tagger ];
+  propagatedBuildInputs = [
+    html5tagger
+    setuptools
+  ];
 
   postInstall = ''
     cp tracerite/style.css $out/${python.sitePackages}/tracerite
