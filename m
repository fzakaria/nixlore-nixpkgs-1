From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-redis: 2.15.4 -> 2.15.5
Date: Wed, 04 Sep 2024 09:14:29 +0000
Message-ID: <339499.patch.34f99cc9bbb1@nixpkgs.nixlore.dev>
In-Reply-To: <339499@nixpkgs.nixlore.dev>
References: <339499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339499/commits/34f99cc9bbb10a9c2e9367b51510a16a4c848f16
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-redis-v2.15.5/packages/google-cloud-redis/CHANGELOG.md
---
 .../python-modules/google-cloud-redis/default.nix     | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-redis/default.nix b/pkgs/development/python-modules/google-cloud-redis/default.nix
index 83a14eb68c4f..7944da13d932 100644
--- a/pkgs/development/python-modules/google-cloud-redis/default.nix
+++ b/pkgs/development/python-modules/google-cloud-redis/default.nix
@@ -13,19 +13,20 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-redis";
-  version = "2.15.4";
+  version = "2.15.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-vG8+mL1A5j9Cuwzmz+aYbjmYXWlGCzriDNtQoLbwmoU=";
+    pname = "google_cloud_redis";
+    inherit version;
+    hash = "sha256-0k3Ww3mznGAUQ4uQMAA+/5gTr71a8rj730cz3GXzZ2A=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     google-api-core
     proto-plus
     protobuf
