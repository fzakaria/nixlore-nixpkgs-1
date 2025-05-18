From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghunt: 2.1.0 -> 2.3.3
Date: Sun, 18 May 2025 11:35:59 +0000
Message-ID: <408344.patch.a6b28e33549a@nixpkgs.nixlore.dev>
In-Reply-To: <408344@nixpkgs.nixlore.dev>
References: <408344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408344/commits/a6b28e33549a3803d856ac258f6500f98e280caa
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghunt/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gh/ghunt/package.nix b/pkgs/by-name/gh/ghunt/package.nix
index 0f4c42ff05dd..975774ff09fa 100644
--- a/pkgs/by-name/gh/ghunt/package.nix
+++ b/pkgs/by-name/gh/ghunt/package.nix
@@ -6,20 +6,22 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ghunt";
-  version = "2.1.0";
+  version = "2.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mxrch";
     repo = "ghunt";
-    tag = "v${version}";
-    hash = "sha256-UeHVATTyAH3Xdm/NVSUhiicM+tZ4UnLeJsy1jSLK3v8=";
+    # The newer releases aren't git-tagged to we just take the
+    # commit with the version bump
+    rev = "5782248bfd92a24875e112ed0a83e6986d4c70d0";
+    hash = "sha256-SQk/hy4r9LIffsu3kxLTv5LCcEvcZkP2jhmPA6Fzo8U=";
   };
 
   pythonRelaxDeps = true;
 
   nativeBuildInputs = with python3.pkgs; [
-    setuptools
+    poetry-core
   ];
 
   propagatedBuildInputs =
@@ -29,6 +31,7 @@ python3.pkgs.buildPythonApplication rec {
       autoslot
       beautifulsoup4
       beautifultable
+      dnspython
       geopy
       httpx
       humanize
@@ -39,7 +42,7 @@ python3.pkgs.buildPythonApplication rec {
       protobuf
       python-dateutil
       rich
-      trio
+      rich-argparse
       packaging
     ]
     ++ httpx.optional-dependencies.http2;
