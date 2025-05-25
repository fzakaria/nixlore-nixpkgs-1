From: "p0lyw0lf" <p0lyw0lf@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python313Packages.tracerite: add missing dep
Date: Sun, 25 May 2025 10:00:49 +0000
Message-ID: <410753.patch.1053ed0ed162@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/1053ed0ed1624ea0de584f7c71d3bb5d23df00b5
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ce8ed644c81b2b6a8fd93715eeaee33158d86ed)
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
