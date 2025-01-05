From: "Sheheryar Parvaz" <me@cherryman.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Sun, 05 Jan 2025 19:42:03 +0000
Message-ID: <371232.patch.ce76a6c4f73e@nixpkgs.nixlore.dev>
In-Reply-To: <371232@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232/commits/ce76a6c4f73e05454abe70f480963567417662e7
X-GitHub-Login: cherryman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/frida-python/default.nix   | 38 ++++++++++++++++---
 1 file changed, 33 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
index bd7b493af68f..7decc1885e6f 100644
--- a/pkgs/development/python-modules/frida-python/default.nix
+++ b/pkgs/development/python-modules/frida-python/default.nix
@@ -1,19 +1,44 @@
 {
   lib,
   fetchPypi,
+  stdenvNoCC,
   buildPythonPackage,
 }:
-
-buildPythonPackage rec {
-  pname = "frida-python";
+let
   version = "16.5.7";
   format = "wheel";
+  inherit (stdenvNoCC.hostPlatform) system;
+
+  # https://pypi.org/project/frida/#files
+  pypiMeta =
+    {
+      x86_64-linux = {
+        hash = "sha256-+2P+Be7xDWBHesqcGupt6gGdUmda0zIp8HkyJqzGgio=";
+        platform = "manylinux1_x86_64";
+      };
+      aarch64-linux = {
+        hash = "sha256-CH7+4ehbrQ4JcRO7CxCVeMLPO57qzAWQPOhywbpmRE8=";
+        platform = "manylinux2014_aarch64";
+      };
+      x86_64-darwin = {
+        hash = "sha256-nG/ZDZ8jbClbzn3/raMC2JdqS2QQMEyGN/jnJLZGfWs=";
+        platform = "macosx_10_13_x86_64";
+      };
+      aarch64-darwin = {
+        hash = "sha256-6hbIKv3R4deqrZyCGXwpXk84ej8elpPGYvfUi5DCmtM=";
+        platform = "macosx_11_0_arm64";
+      };
+    }
+    .${system} or (throw "Unsupported system: ${system}");
+in
+buildPythonPackage {
+  pname = "frida-python";
+  inherit version format;
 
   src = fetchPypi {
     pname = "frida";
     inherit version format;
-    hash = "sha256-+2P+Be7xDWBHesqcGupt6gGdUmda0zIp8HkyJqzGgio=";
-    platform = "manylinux1_x86_64";
+    inherit (pypiMeta) hash platform;
     abi = "abi3";
     python = "cp37";
     dist = "cp37";
@@ -31,6 +56,9 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ s1341 ];
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
     ];
   };
 }
