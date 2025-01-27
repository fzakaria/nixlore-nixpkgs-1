From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] openai-whisper: 20240930 -> 20240930-unstable-2025-01-04
Date: Mon, 27 Jan 2025 09:04:17 +0000
Message-ID: <377253.patch.d9e4f2d3f677@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/d9e4f2d3f6776d0a5498ec787ca6f28080976cec
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update because of broken version parsing in setup.py.
---
 .../python-modules/openai-whisper/default.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
index 10b4f06d27e1..4c0327558971 100644
--- a/pkgs/development/python-modules/openai-whisper/default.nix
+++ b/pkgs/development/python-modules/openai-whisper/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "whisper";
-  version = "20240930";
+  version = "20240930-unstable-2025-01-04";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openai";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-6wfHJM2pg+y1qUfVF1VRG86G3CtQ+UNIwMXR8pPi2k4=";
+    repo = "whisper";
+    rev = "517a43ecd132a2089d85f4ebc044728a71d49f6e";
+    hash = "sha256-RYcQC70E27gtW4gzoPJU132Dm7CnSg8d2/GEfyUyXU4=";
   };
 
   patches = [
@@ -44,9 +44,9 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     more-itertools
     numba
     numpy
