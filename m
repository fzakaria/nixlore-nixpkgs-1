From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] searxng: 0-unstable-2024-05-31 -> 0-unstable-2024-06-19
Date: Wed, 19 Jun 2024 04:46:47 +0000
Message-ID: <320935.patch.3dc779576e8e@nixpkgs.nixlore.dev>
In-Reply-To: <320935@nixpkgs.nixlore.dev>
References: <320935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320935/commits/3dc779576e8ec7e3fe641a0830d68df31ec61976
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff:
https://github.com/searxng/searxng/compare/18fb701be225560b3fb1011cc533f785823f26a4..acf3f109b2a99a5e6f25f5f2975016a36673c6ef
---
 pkgs/by-name/se/searxng/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index bc347fb4966e..3c29106f3e27 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -7,22 +7,17 @@
 python3.pkgs.toPythonModule (
   python3.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2024-05-31";
+    version = "0-unstable-2024-06-19";
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "18fb701be225560b3fb1011cc533f785823f26a4";
-      hash = "sha256-okE/Uxl7YqcM99kLJ4KAlMQi50x5m0bPfYp5bv62WEw=";
+      rev = "acf3f109b2a99a5e6f25f5f2975016a36673c6ef";
+      hash = "sha256-NdFnB5JEaWo7gt+RwxKxkVtEL8uGLlc4z0ROHN+zoL4=";
     };
 
     postPatch = ''
       sed -i 's/==.*$//' requirements.txt
-
-      # can't be fetchpatched as it is essentially empty and it complains about that
-      # TODO: drop when updating to a version that includes https://github.com/searxng/searxng/pull/3563
-      touch searx/answerers/random/__init__.py
-      touch searx/answerers/statistics/__init__.py
     '';
 
     preBuild =
@@ -44,7 +39,7 @@ python3.pkgs.toPythonModule (
         EOF
       '';
 
-    propagatedBuildInputs =
+    dependencies =
       with python3.pkgs;
       [
         babel
