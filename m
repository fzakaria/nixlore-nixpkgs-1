From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyzotero: 1.13.0 -> 1.18.0
Date: Sat, 12 Dec 2026 11:19:48 +0000
Message-ID: <601258.patch.7255f9ae1f26@nixpkgs.nixlore.dev>
In-Reply-To: <601258@nixpkgs.nixlore.dev>
References: <601258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601258/commits/7255f9ae1f26cc3d700cd523fde02f1344decc97
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212111948.IWrnrcp4gw9MjopK_2SAJzHU5iwzUNDbisa3WNFYptU@z>

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pyzotero/default.nix       | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyzotero/default.nix b/pkgs/development/python-modules/pyzotero/default.nix
index c9a9dfc2d59a..f681b118abe3 100644
--- a/pkgs/development/python-modules/pyzotero/default.nix
+++ b/pkgs/development/python-modules/pyzotero/default.nix
@@ -7,13 +7,14 @@
   uv-build,
 
   # dependencies
-  bibtexparser,
+  bibtexparser_2,
   feedparser,
-  httpx,
+  httpx2,
+  pylatexenc,
   whenever,
-  pytest-asyncio,
 
   # tests
+  pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
   python-dateutil,
@@ -22,29 +23,35 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyzotero";
-  version = "1.13.0";
+  version = "1.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "urschrei";
     repo = "pyzotero";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Ew5u6+a+8wv0scyQ4IOcZWCimEQLbe9OuKBIKrPoXc=";
+    hash = "sha256-DIgMPXGLbd6N77gDz033eHJgU6da9cS+esC85bLT1Vc=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.14,<0.9.0" "uv-build"
+      --replace-fail \
+        "uv_build>=0.8.14,<0.12.0" \
+        "uv-build"
   '';
 
   build-system = [
     uv-build
   ];
 
+  pythonRelaxDeps = [
+    "httpx2"
+  ];
   dependencies = [
-    bibtexparser
+    bibtexparser_2
     feedparser
-    httpx
+    httpx2
+    pylatexenc
     whenever
   ];
 
