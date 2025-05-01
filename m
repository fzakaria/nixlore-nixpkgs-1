From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wapiti: 3.2.2 -> 3.2.4
Date: Thu, 01 May 2025 20:43:23 +0000
Message-ID: <403435.patch.e1d9f8daed0f@nixpkgs.nixlore.dev>
In-Reply-To: <403435@nixpkgs.nixlore.dev>
References: <403435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403435/commits/e1d9f8daed0f0c13b15128ba118f0c3021ab761b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wapiti-scanner/wapiti/compare/refs/tags/3.2.2...refs/tags/3.2.4

Changelog: https://github.com/wapiti-scanner/wapiti/blob/3.2.4/doc/ChangeLog_Wapiti
---
 pkgs/by-name/wa/wapiti/package.nix | 114 +++++++++++++++++------------
 1 file changed, 67 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/wa/wapiti/package.nix b/pkgs/by-name/wa/wapiti/package.nix
index 9955e422423d..ca2abf9ab6fe 100644
--- a/pkgs/by-name/wa/wapiti/package.nix
+++ b/pkgs/by-name/wa/wapiti/package.nix
@@ -1,67 +1,82 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
+  fetchpatch,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "wapiti";
-  version = "3.2.2";
+  version = "3.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wapiti-scanner";
     repo = "wapiti";
     tag = version;
-    hash = "sha256-sa4bXZiY5yd0wynUjdLnuuX7Ee0w4APd1G/oGy5AUDk=";
+    hash = "sha256-97RYJKCk3oY715mgkFNstrrhWc1Q7jZqktqt7l8uzGs=";
   };
 
+  patches = [
+    # Fixes:
+    # TypeError: AsyncClient.__init__() got an unexpected keyword argument 'proxies'
+    (fetchpatch {
+      name = "fix-wappalyzer-warnings";
+      url = "https://github.com/wapiti-scanner/wapiti/commit/77fe140f8ad4d2fb266f1b49285479f6af25d6b7.patch";
+      hash = "sha256-Htkpr+67V0bp4u8HbMP+yTZ4rlIWDadLZxLDSruDbZY=";
+    })
+  ];
+
   pythonRelaxDeps = true;
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies =
-    with python3.pkgs;
-    [
-      aiocache
-      aiohttp
-      aiosqlite
-      arsenic
-      beautifulsoup4
-      browser-cookie3
-      dnspython
-      h11
-      httpcore
-      httpx
-      httpx-ntlm
-      humanize
-      loguru
-      mako
-      markupsafe
-      mitmproxy
-      prance
-      pyasn1
-      six
-      sqlalchemy
-      tld
-      yaswfp
-    ]
-    ++ httpx.optional-dependencies.brotli
-    ++ httpx.optional-dependencies.socks
-    ++ prance.optional-dependencies.osv;
+  dependencies = with python3Packages; [
+    aiocache
+    aiohttp
+    aiosqlite
+    beautifulsoup4
+    browser-cookie3
+    dnspython
+    h11
+    httpcore
+    httpx
+    httpx-ntlm
+    humanize
+    loguru
+    mako
+    markupsafe
+    mitmproxy
+    msgpack
+    packaging
+    pyasn1
+    sqlalchemy
+    tld
+    typing-extensions
+    urwid
+    yaswfp
+    wapiti-arsenic
+    wapiti-swagger
+  ];
 
   __darwinAllowLocalNetworking = true;
 
-  nativeCheckInputs = with python3.pkgs; [
-    respx
-    pytest-asyncio
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      respx
+      pytest-asyncio
+      pytest-cov-stub
+      pytestCheckHook
+    ]
+    ++ [
+      versionCheckHook
+      writableTmpDirAsHomeHook
+    ];
+  versionCheckProgramArg = "--version";
 
   disabledTests = [
     # Tests requires network access
@@ -140,7 +155,11 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "wapitiCore" ];
 
-  meta = with lib; {
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     description = "Web application vulnerability scanner";
     longDescription = ''
       Wapiti allows you to audit the security of your websites or web applications.
@@ -152,7 +171,8 @@ python3.pkgs.buildPythonApplication rec {
     '';
     homepage = "https://wapiti-scanner.github.io/";
     changelog = "https://github.com/wapiti-scanner/wapiti/blob/${version}/doc/ChangeLog_Wapiti";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "wapiti";
   };
 }
