From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pandera: 0.22.1 -> 0.23.1
Date: Mon, 12 May 2025 21:43:34 +0000
Message-ID: <406581.patch.3a80e0d34839@nixpkgs.nixlore.dev>
In-Reply-To: <406581@nixpkgs.nixlore.dev>
References: <406581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406581/commits/3a80e0d34839248b9f1df7d78df230576cc401e5
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandera/default.nix           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
index 3ec853572a6c..353fd5aa7832 100644
--- a/pkgs/development/python-modules/pandera/default.nix
+++ b/pkgs/development/python-modules/pandera/default.nix
@@ -6,16 +6,15 @@
 
   # build-system
   setuptools,
+  setuptools-scm,
 
   # dependencies
-  multimethod,
   numpy,
   packaging,
   pandas,
   pydantic,
   typeguard,
   typing-inspect,
-  wrapt,
 
   # optional-dependencies
   black,
@@ -39,27 +38,30 @@
 
 buildPythonPackage rec {
   pname = "pandera";
-  version = "0.22.1";
+  version = "0.23.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unionai-oss";
     repo = "pandera";
     tag = "v${version}";
-    hash = "sha256-QOks3L/ZebkoWXWbHMn/tV9SmYSbR+gZ8wpqWoydkPM=";
+    hash = "sha256-aKyuOA/N5QPv6NoN6OFNSFMuN4+8XMpglVtoDFDJZBs=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   dependencies = [
-    multimethod
     numpy
     packaging
     pandas
     pydantic
     typeguard
     typing-inspect
-    wrapt
   ];
 
   optional-dependencies =
