From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bugzilla: update 3.2.0 -> 3.3.0
Date: Thu, 17 Oct 2024 02:51:04 +0000
Message-ID: <349185.patch.778ade01d993@nixpkgs.nixlore.dev>
In-Reply-To: <349185@nixpkgs.nixlore.dev>
References: <349185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349185/commits/778ade01d99365ef2123f30c742b41e1d181b036
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bugzilla/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bugzilla/default.nix b/pkgs/development/python-modules/bugzilla/default.nix
index 3125ed30624f..4ddc77de4c47 100644
--- a/pkgs/development/python-modules/bugzilla/default.nix
+++ b/pkgs/development/python-modules/bugzilla/default.nix
@@ -3,19 +3,20 @@
   buildPythonPackage,
   fetchPypi,
   requests,
+  responses,
   pytestCheckHook,
   glibcLocalesUtf8,
 }:
 
 buildPythonPackage rec {
   pname = "bugzilla";
-  version = "3.2.0";
+  version = "3.3.0";
   format = "setuptools";
 
   src = fetchPypi {
-    pname = "python-${pname}";
+    pname = "python_${pname}";
     inherit version;
-    sha256 = "TvyM+il4N8nk6rIg4ZcXZxW9Ye4zzsLBsPJ5DweGA4c=";
+    sha256 = "sha256-4YIgFx4DPrO6YAxNE5NZ0BqhrOwdrrxDCJEORQdj3kc=";
   };
 
   propagatedBuildInputs = [ requests ];
@@ -23,6 +24,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     glibcLocalesUtf8
+    responses
   ];
 
   preCheck = ''
