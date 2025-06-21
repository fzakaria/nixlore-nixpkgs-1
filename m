From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stacs: 0.2.0 -> 0.5.1
Date: Sat, 21 Jun 2025 05:10:53 +0000
Message-ID: <418629.patch.9c070c95dd37@nixpkgs.nixlore.dev>
In-Reply-To: <418629@nixpkgs.nixlore.dev>
References: <418629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418629/commits/9c070c95dd373be7ed339f637f7b08dedc8e08ce
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stacscan/stacs/compare/0.2.0...0.5.1
---
 pkgs/by-name/st/stacs/package.nix | 36 ++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/stacs/package.nix b/pkgs/by-name/st/stacs/package.nix
index 4d96c29f1730..75f2dafe7e9f 100644
--- a/pkgs/by-name/st/stacs/package.nix
+++ b/pkgs/by-name/st/stacs/package.nix
@@ -2,31 +2,47 @@
   lib,
   fetchFromGitHub,
   python3,
+  libarchive,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "stacs";
-  version = "0.2.0";
+  version = "0.5.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stacscan";
     repo = "stacs";
-    rev = version;
-    sha256 = "00ZYdpJktqUXdzPcouHyZcOQyFm7jdFNVuDqsufOviE=";
+    tag = version;
+    hash = "sha256-u0yFzId5RAOnJfTDPRUc8E624zIWyCDe3/WlrJ5iuxA=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    setupmeta
+  # remove upstream workaround for darwin
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'if platform.system() == "Darwin":' "if False:"
+  '';
+
+  buildInputs = [ libarchive ];
+
+  build-system = with python3.pkgs; [
+    pybind11
+    setuptools
+    setuptools-scm
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     click
+    colorama
     pydantic_1
-    typing-extensions
     yara-python
+    zstandard
   ];
 
+  pythonRelaxDeps = [ "yara-python" ];
+
   nativeCheckInputs = with python3.pkgs; [
+    pytest-cov-stub
     pytestCheckHook
   ];
 
@@ -34,11 +50,11 @@ python3.pkgs.buildPythonApplication rec {
     "stacs"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Static token and credential scanner";
     mainProgram = "stacs";
     homepage = "https://github.com/stacscan/stacs";
-    license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [ fab ];
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
