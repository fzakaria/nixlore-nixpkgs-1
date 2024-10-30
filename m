From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.image-go-nord: add missing dependencies
Date: Wed, 30 Oct 2024 22:16:36 +0000
Message-ID: <352473.patch.f7ee49edba46@nixpkgs.nixlore.dev>
In-Reply-To: <352473@nixpkgs.nixlore.dev>
References: <352473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352473/commits/f7ee49edba4622d86dc8d24884e1399df9d75632
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/image-go-nord/default.nix           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/image-go-nord/default.nix b/pkgs/development/python-modules/image-go-nord/default.nix
index 5350b3180d29..7138340d94a6 100644
--- a/pkgs/development/python-modules/image-go-nord/default.nix
+++ b/pkgs/development/python-modules/image-go-nord/default.nix
@@ -2,9 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  ffmpeg-python,
+  numpy,
   pillow,
   pytestCheckHook,
   pythonOlder,
+  requests,
 }:
 
 buildPythonPackage rec {
@@ -20,7 +23,12 @@ buildPythonPackage rec {
     hash = "sha256-2Dnl0dcdMo4PnhHTb/5cJ7C0CvW84av4CCbrTLPqopg=";
   };
 
-  propagatedBuildInputs = [ pillow ];
+  propagatedBuildInputs = [
+    ffmpeg-python
+    numpy
+    pillow
+    requests
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
