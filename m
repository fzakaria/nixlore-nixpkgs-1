From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.blockfrost-python: patch version number
Date: Fri, 01 Nov 2024 03:09:31 +0000
Message-ID: <352776.patch.f473d461cced@nixpkgs.nixlore.dev>
In-Reply-To: <352776@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776/commits/f473d461cced6399ebecf2e74754f52ee15ea7fd
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blockfrost-python/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blockfrost-python/default.nix b/pkgs/development/python-modules/blockfrost-python/default.nix
index 7afc1b091952..5ed77e624adb 100644
--- a/pkgs/development/python-modules/blockfrost-python/default.nix
+++ b/pkgs/development/python-modules/blockfrost-python/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   # Python deps
   requests,
   setuptools,
@@ -20,11 +21,22 @@ buildPythonPackage rec {
     hash = "sha256-mN26QXxizDR+o2V5C2MlqVEbRns1BTmwZdUnnHNcFzw=";
   };
 
-  propagatedBuildInputs = [
-    requests
+  patches = [
+    (fetchpatch2 {
+      name = "blockfrost-python-fix-version";
+      url = "https://github.com/blockfrost/blockfrost-python/commit/02fdc67ff6d1333c0855e740114585852bbfa0bc.patch?full_index=1";
+      hash = "sha256-070tnWxOnVNsCYXmBFo39JUgQDqphdpqx3A9OIuC94U=";
+    })
+  ];
+
+  build-system = [
     setuptools
   ];
 
+  dependencies = [
+    requests
+  ];
+
   pythonImportsCheck = [ "blockfrost" ];
 
   meta = with lib; {
