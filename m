From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-os-config: 1.17.4 -> 1.17.5
Date: Wed, 04 Sep 2024 08:37:40 +0000
Message-ID: <339484.patch.9bd985ba9396@nixpkgs.nixlore.dev>
In-Reply-To: <339484@nixpkgs.nixlore.dev>
References: <339484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339484/commits/9bd985ba93968f14e187dd67759d82cf51d5366e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-os-config-v1.17.5/packages/google-cloud-os-config/CHANGELOG.md
---
 .../python-modules/google-cloud-os-config/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-os-config/default.nix b/pkgs/development/python-modules/google-cloud-os-config/default.nix
index e4c45f2e3fb4..ab2af5b45cbf 100644
--- a/pkgs/development/python-modules/google-cloud-os-config/default.nix
+++ b/pkgs/development/python-modules/google-cloud-os-config/default.nix
@@ -13,19 +13,20 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-os-config";
-  version = "1.17.4";
+  version = "1.17.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ocZ41cEZVjSfFMVoNiPOxwaymn9eylWmw6qlp/R/yMQ=";
+    pname = "google_cloud_os_config";
+    inherit version;
+    hash = "sha256-O4yGoidanx9zdMb+KhjTljEjaXTC0A2kbejzL0VWTCg=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     google-api-core
     proto-plus
     protobuf
