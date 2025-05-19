From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.gradio-client: 1.10.0 -> 1.10.1
Date: Mon, 19 May 2025 23:10:22 +0000
Message-ID: <408890.patch.72a57eb3a9ec@nixpkgs.nixlore.dev>
In-Reply-To: <408890@nixpkgs.nixlore.dev>
References: <408890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408890/commits/72a57eb3a9ec1892ffa0beeb4d7805d1db9882db
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gradio-app/gradio/releases/tag/gradio_client@1.10.1
---
 pkgs/development/python-modules/gradio/client.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index e58dd2fc42a0..222dd15797af 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -11,7 +11,6 @@
   hatch-fancy-pypi-readme,
 
   # dependencies
-  setuptools,
   fsspec,
   httpx,
   huggingface-hub,
@@ -32,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "gradio-client";
-  version = "1.10.0";
+  version = "1.10.1";
   pyproject = true;
 
   # no tests on pypi
@@ -42,7 +41,7 @@ buildPythonPackage rec {
     # not to be confused with @gradio/client@${version}
     tag = "gradio_client@${version}";
     sparseCheckout = [ "client/python" ];
-    hash = "sha256-6sfY8a6CCfkczsF4yvjOuUZOcyiXx1zK7pUHUtYMq/Q=";
+    hash = "sha256-jIJkJvXy4mKQN0gVb4nm3hCzgk9qofBrXc3Tws2n2qw=";
   };
 
   sourceRoot = "${src.name}/client/python";
@@ -61,7 +60,6 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    setuptools # needed for 'pkg_resources'
     fsspec
     httpx
     huggingface-hub
