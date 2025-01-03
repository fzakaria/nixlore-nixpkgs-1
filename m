From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.comicon: 1.2.1 -> 1.3.0
Date: Fri, 03 Jan 2025 13:22:48 +0000
Message-ID: <370595.patch.9c03c328c0ce@nixpkgs.nixlore.dev>
In-Reply-To: <370595@nixpkgs.nixlore.dev>
References: <370595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370595/commits/9c03c328c0ce62a5beadde7734897789bc1b96ac
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../python-modules/comicon/default.nix            | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comicon/default.nix b/pkgs/development/python-modules/comicon/default.nix
index 2f0ecbaafbca..d57701eb250d 100644
--- a/pkgs/development/python-modules/comicon/default.nix
+++ b/pkgs/development/python-modules/comicon/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   poetry-core,
   pythonOlder,
   ebooklib,
@@ -13,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "comicon";
-  version = "1.2.1";
+  version = "1.3.0";
   pyproject = true;
   disabled = pythonOlder "3.10";
 
@@ -21,9 +22,19 @@ buildPythonPackage rec {
     owner = "potatoeggy";
     repo = "comicon";
     tag = "v${version}";
-    hash = "sha256-FvAgcpYvUTTE24jJB2ZxSNcNjAIyUBa3BaysjWXurtg=";
+    hash = "sha256-0AGCTnStyBVL7DVkrUFyD60xnuuO1dcl+Twdyy+uq1Y=";
   };
 
+  patches = [
+    # Upstream forgot to bump the version before tagging
+    # See https://github.com/potatoeggy/comicon/commit/d698f0f03b1a391f988176885686e9fca135676e
+    (fetchpatch2 {
+      name = "comicon-version-bump.patch";
+      url = "https://github.com/potatoeggy/comicon/commit/d698f0f03b1a391f988176885686e9fca135676e.diff";
+      hash = "sha256-ZHltw4OSYuHF8mH0kBZDsuozPy08Bm7nme+XSwfGNn8=";
+    })
+  ];
+
   nativeBuildInputs = [
     poetry-core
   ];
