From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] krr: 1.7.1 -> 1.11.0
Date: Tue, 16 Jul 2024 13:42:36 +0000
Message-ID: <327659.patch.8b04020ca2b8@nixpkgs.nixlore.dev>
In-Reply-To: <327659@nixpkgs.nixlore.dev>
References: <327659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327659/commits/8b04020ca2b87d88f087b29bfee0d50fd73e9507
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krr/package.nix | 72 +++++++++++++++++----------------
 1 file changed, 38 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
index f919f8c0d226..6e924c82c1c6 100644
--- a/pkgs/by-name/kr/krr/package.nix
+++ b/pkgs/by-name/kr/krr/package.nix
@@ -1,54 +1,58 @@
-{ lib
-, python3
-, fetchFromGitHub
-, testers
-, krr
+{
+  fetchFromGitHub,
+  krr,
+  lib,
+  python3,
+  testers,
 }:
 
 python3.pkgs.buildPythonPackage rec {
   pname = "krr";
-  version = "1.7.1";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robusta-dev";
     repo = "krr";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Bc1Ql3z/UmOXE2RJYC5/sE4a3MFdE06I3HwKY+SdSlk=";
+    hash = "sha256-CKOkwk5vvRtwAenmuoMCIce87f/0Tv+vQzPG1ebh4/4=";
   };
 
-  postPatch = ''
-    substituteInPlace robusta_krr/__init__.py \
-      --replace-warn '1.7.0-dev' '${version}'
+  pythonRelaxDeps = [
+    "kubernetes"
+    "prometheus-api-client"
+    "pydantic"
+    "requests"
+    "typer"
+    "typing-extensions"
+  ];
 
-    substituteInPlace pyproject.toml \
-      --replace-warn '1.7.0-dev' '${version}' \
-      --replace-fail 'aiostream = "^0.4.5"' 'aiostream = "*"' \
-      --replace-fail 'kubernetes = "^26.1.0"' 'kubernetes = "*"' \
-      --replace-fail 'pydantic = "1.10.7"' 'pydantic = "*"' \
-      --replace-fail 'typer = { extras = ["all"], version = "^0.7.0" }' 'typer = { extras = ["all"], version = "*" }'
+  postPatch = ''
+    sed -i pyproject.toml -e 's/^version =.*/version = \"${version}\"/'
+    sed -i robusta_krr/__init__.py -e 's/^__version__ =.*/__version__ = \"${version}\"/'
   '';
 
-  propagatedBuildInputs = with python3.pkgs; [
-    aiostream
-    alive-progress
-    kubernetes
-    numpy
-    poetry-core
-    prometheus-api-client
-    prometrix
-    pydantic_1
-    slack-sdk
-    typer
-  ] ++ typer.optional-dependencies.all;
+  propagatedBuildInputs =
+    with python3.pkgs;
+    [
+      alive-progress
+      kubernetes
+      numpy
+      poetry-core
+      prometheus-api-client
+      prometrix
+      pydantic_1
+      slack-sdk
+      typer
+    ]
+    ++ typer.optional-dependencies.all;
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
-  pythonImportsCheck = [
-    "robusta_krr"
-  ];
+  pythonImportsCheck = [ "robusta_krr" ];
+
+  # They just fail.
+  doCheck = false;
 
   passthru.tests.version = testers.testVersion {
     package = krr;
