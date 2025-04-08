From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pythonPackages.uv-dynamic-versioning_0.6.0_?= =?utf-8?q?=E2=86=92_0.8.0?=
Date: Tue, 08 Apr 2025 15:40:40 +0000
Message-ID: <397144.c2786873220@nixpkgs.nixlore.dev>
In-Reply-To: <397144@nixpkgs.nixlore.dev>
References: <397144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397144#issuecomment-2786873220
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried naively upgrading this package, but I am facing `RuntimeError: Error getting the version from source `uv-dynamic-versioning`: Unable to find 'git' program`.

```patch
diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
index f31733bd045d..4cfb32dd9a1e 100644
--- a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
@@ -12,6 +12,7 @@
   pydantic,
   returns,
   tomlkit,
+  jinja2,
 
   # tests
   gitpython,
@@ -21,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "uv-dynamic-versioning";
-  version = "0.6.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -30,7 +31,7 @@ buildPythonPackage rec {
     tag = "v${version}";
     # Tests perform mock operations on the local repo
     leaveDotGit = true;
-    hash = "sha256-rcvNQ6QrVu2pp1aWTalNK2R7CW/NfFGmu4Dea1EN2ZA=";
+    hash = "sha256-DO10OGij7koV5VYqywRR28pg0sEOAuGpqz1Ksf39MQo=";
   };
 
   build-system = [
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     pydantic
     returns
     tomlkit
+    jinja2
   ];
 
   pythonImportsCheck = [
```
