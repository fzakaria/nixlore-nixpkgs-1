From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mitmproxy-macos: 0.5.1 -> 0.9.2
Date: Tue, 08 Oct 2024 09:08:40 +0000
Message-ID: <347259.patch.50754a99da22@nixpkgs.nixlore.dev>
In-Reply-To: <347259@nixpkgs.nixlore.dev>
References: <347259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347259/commits/50754a99da225263c54a2e388754fe9426274905
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mitmproxy-macos/default.nix               | 24 ++++++++-----------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
index 08228102cf1b..34e384015345 100644
--- a/pkgs/development/python-modules/mitmproxy-macos/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-macos/default.nix
@@ -1,29 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
+  fetchPypi,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "mitmproxy-macos";
-  version = "0.5.1";
-  pyproject = true;
+  version = "0.9.2";
+  format = "wheel";
 
   disabled = pythonOlder "3.10";
 
-  src = fetchFromGitHub {
-    owner = "mitmproxy";
-    repo = "mitmproxy_rs";
-    rev = "refs/tags/${version}";
-    hash = "sha256-nrm1T2yaGVmYsubwNJHPnPDC/A/jYiKVzwBKmuc9MD4=";
+  src = fetchPypi {
+    pname = "mitmproxy_macos";
+    inherit version;
+    format = "wheel";
+    dist = "py3";
+    python = "py3";
+    hash = "sha256-Q19gQF6qnoF0TDmeZIxu90A5/ur7N7sDcoeBi2LaNrg=";
   };
 
-  sourceRoot = "${src.name}/mitmproxy-macos";
-
-  nativeBuildInputs = [ hatchling ];
-
   pythonImportsCheck = [ "mitmproxy_macos" ];
 
   meta = with lib; {
@@ -33,6 +30,5 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ boltzmannrain ];
     platforms = platforms.darwin;
-    broken = true; # last successful build 2023-12-04
   };
 }
