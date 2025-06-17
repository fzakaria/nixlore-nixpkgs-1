From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wyoming-faster-whisper: 2.4.0 -> 2.5.0
Date: Tue, 17 Jun 2025 02:27:24 +0000
Message-ID: <417413.patch.7c5f3718ee68@nixpkgs.nixlore.dev>
In-Reply-To: <417413@nixpkgs.nixlore.dev>
References: <417413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417413/commits/7c5f3718ee680b755e641675719b00996f423ab0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/wyoming-faster-whisper/releases/tag/v2.5.0
---
 pkgs/by-name/wy/wyoming-faster-whisper/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
index 654491f0bbba..a21832dc6e66 100644
--- a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "wyoming-faster-whisper";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "wyoming-faster-whisper";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Ai28i+2/oWI2Y61x7U5an5MBHfuBaGy6qZZwZydS308=";
+    hash = "sha256-MKB6gZdGdAYoNK8SRiDHG8xtMZ5mXdaSn+bH4T6o/K4=";
   };
 
   build-system = with python3Packages; [
@@ -30,6 +30,15 @@ python3Packages.buildPythonApplication rec {
     wyoming
   ];
 
+  optional-dependencies = {
+    transformers =
+      with python3Packages;
+      [
+        transformers
+      ]
+      ++ transformers.optional-dependencies.torch;
+  };
+
   pythonImportsCheck = [
     "wyoming_faster_whisper"
   ];
