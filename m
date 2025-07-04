From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arjun: 2.2.2 -> 2.2.7
Date: Fri, 04 Jul 2025 19:43:06 +0000
Message-ID: <422499.patch.122cb2daeb03@nixpkgs.nixlore.dev>
In-Reply-To: <422499@nixpkgs.nixlore.dev>
References: <422499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422499/commits/122cb2daeb03fe4dce0d20c2210717bb78b99f16
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/s0md3v/Arjun/blob/2.2.7/CHANGELOG.md
---
 pkgs/by-name/ar/arjun/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ar/arjun/package.nix b/pkgs/by-name/ar/arjun/package.nix
index 0fdfcfe6746d..b05a4f4159af 100644
--- a/pkgs/by-name/ar/arjun/package.nix
+++ b/pkgs/by-name/ar/arjun/package.nix
@@ -6,32 +6,28 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "arjun";
-  version = "2.2.2";
+  version = "2.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "s0md3v";
     repo = "Arjun";
     tag = version;
-    hash = "sha256-odVUFs517RSp66MymniSeTKTntQtXomjC68Hhdsglf0=";
+    hash = "sha256-XEfCQEvRCvmNQ8yOlaR0nd7knhK1fQIrXEfQgrdVDrs=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-    wheel
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    requests
+  dependencies = with python3.pkgs; [
     dicttoxml
+    ratelimit
+    requests
   ];
 
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "arjun"
-  ];
+  pythonImportsCheck = [ "arjun" ];
 
   meta = {
     description = "HTTP parameter discovery suite";
