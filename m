From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dazel: 0.0.42 -> 0.0.43
Date: Wed, 02 Jul 2025 11:46:39 +0000
Message-ID: <421762.patch.22fbb1a8d1af@nixpkgs.nixlore.dev>
In-Reply-To: <421762@nixpkgs.nixlore.dev>
References: <421762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421762/commits/22fbb1a8d1af4f5405c10d768cf89ac59807aa26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dazel/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/dazel/default.nix b/pkgs/development/tools/dazel/default.nix
index 9ec8eed0a9f1..cfc669c4feb8 100644
--- a/pkgs/development/tools/dazel/default.nix
+++ b/pkgs/development/tools/dazel/default.nix
@@ -2,15 +2,18 @@
   lib,
   buildPythonApplication,
   fetchPypi,
+  setuptools,
 }:
 buildPythonApplication rec {
-  version = "0.0.42";
-  format = "setuptools";
   pname = "dazel";
+  version = "0.0.43";
+  pyproject = true;
+
+  build-system = [ setuptools ];
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JE7+GS7DpuFoC2LK3dvYvjtOdzRxFMHzgZRfvrGBDtQ=";
+    hash = "sha256-2enQRKg4CAPGHte02io+EfiW9AmuP3Qi41vNQeChg+8=";
   };
 
   meta = {
