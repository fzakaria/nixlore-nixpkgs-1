From: "Benjamin Hajdukiewicz" <70604257+katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ydata-profiling: 4.8.3 -> 4.9.0
Date: Wed, 04 Sep 2024 12:37:13 +0000
Message-ID: <339527.patch.2585dc64be69@nixpkgs.nixlore.dev>
In-Reply-To: <339527@nixpkgs.nixlore.dev>
References: <339527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339527/commits/2585dc64be69e2f9adfa0ac95b269c207400f3a3
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ydata-profiling/default.nix         | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
index 8ad3ac196714..2587e485b48b 100644
--- a/pkgs/development/python-modules/ydata-profiling/default.nix
+++ b/pkgs/development/python-modules/ydata-profiling/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "ydata-profiling";
-  version = "4.8.3";
+  version = "4.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -36,14 +36,18 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ydataai";
     repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-tMwhoVnn65EvZK5NBvh/G36W8tH7I9qaL+NTK3IZVdI=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OZCgtnsLXLJ0m1t/mWqQTbFL8DPKaR9Tr7QCGT2HpvE=";
   };
 
   preBuild = ''
     echo ${version} > VERSION
   '';
 
+  pythonRelaxDeps = [
+    "scipy"
+  ];
+
   propagatedBuildInputs = [
     dacite
     htmlmin
