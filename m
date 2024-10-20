From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Modules.faster-whisper: 1.0.3 -> unstable-2024-07-26
Date: Sun, 20 Oct 2024 19:02:22 +0000
Message-ID: <350083.patch.97b7c11d8861@nixpkgs.nixlore.dev>
In-Reply-To: <350083@nixpkgs.nixlore.dev>
References: <350083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350083/commits/97b7c11d88610721a346913aecc3a26cbdf30eb4
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/faster-whisper/default.nix          | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/faster-whisper/default.nix b/pkgs/development/python-modules/faster-whisper/default.nix
index 8dff7f5a3944..ec14d3b0dfd3 100644
--- a/pkgs/development/python-modules/faster-whisper/default.nix
+++ b/pkgs/development/python-modules/faster-whisper/default.nix
@@ -19,13 +19,14 @@
 
 buildPythonPackage rec {
   pname = "faster-whisper";
-  version = "1.0.3";
+  version = "unstable-2024-07-26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SYSTRAN";
     repo = "faster-whisper";
-    rev = "refs/tags/v${version}";
+    # rev = "refs/tags/v${version}";
+    rev = "d57c5b40b06e59ec44240d93485a95799548af50";
     hash = "sha256-C/O+wt3dykQJmH+VsVkpQwEAdyW8goMUMKR0Z3Y7jdo=";
   };
 
@@ -33,7 +34,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  pythonRelaxDeps = [ "tokenizers" ];
+  pythonRelaxDeps = [
+    "tokenizers"
+    "av"
+  ];
 
   dependencies = [
     av
