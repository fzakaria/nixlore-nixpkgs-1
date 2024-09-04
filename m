From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-tasks: 2.16.4 -> 2.16.5
Date: Wed, 04 Sep 2024 08:42:45 +0000
Message-ID: <339487.patch.9ce89ec5c223@nixpkgs.nixlore.dev>
In-Reply-To: <339487@nixpkgs.nixlore.dev>
References: <339487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339487/commits/9ce89ec5c223c3eb8fa98500c62fffa97730dafc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-tasks-v2.16.5/packages/google-cloud-tasks/CHANGELOG.md
---
 .../python-modules/google-cloud-tasks/default.nix     | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-tasks/default.nix b/pkgs/development/python-modules/google-cloud-tasks/default.nix
index 144f568cd484..a5388a85cf08 100644
--- a/pkgs/development/python-modules/google-cloud-tasks/default.nix
+++ b/pkgs/development/python-modules/google-cloud-tasks/default.nix
@@ -15,19 +15,20 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-tasks";
-  version = "2.16.4";
+  version = "2.16.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-YQM8Ht19xao7n75cjetkvgxQ4LrunZRl8/i3WyzaVbk=";
+    pname = "google_cloud_tasks";
+    inherit version;
+    hash = "sha256-i9wpSgnjRkfhIKLkDdfsIIcwJNX04JOLL/DDn/N07aw=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     google-api-core
     grpc-google-iam-v1
     proto-plus
