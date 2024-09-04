From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-asset: 3.26.2 -> 3.26.3
Date: Wed, 04 Sep 2024 08:00:47 +0000
Message-ID: <339464.patch.a22972f134a4@nixpkgs.nixlore.dev>
In-Reply-To: <339464@nixpkgs.nixlore.dev>
References: <339464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339464/commits/a22972f134a47941205d06ee80315c4613437a29
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-asset-v3.26.3/packages/google-cloud-asset/CHANGELOG.md
---
 .../python-modules/google-cloud-asset/default.nix        | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-asset/default.nix b/pkgs/development/python-modules/google-cloud-asset/default.nix
index 350faaddb76d..127b51a742e1 100644
--- a/pkgs/development/python-modules/google-cloud-asset/default.nix
+++ b/pkgs/development/python-modules/google-cloud-asset/default.nix
@@ -20,14 +20,15 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-asset";
-  version = "3.26.2";
+  version = "3.26.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-DCFDVdtuXwY7hphChHSzCTc8hw8MEohX67SRGOaRQ6A=";
+    pname = "google_cloud_asset";
+    inherit version;
+    hash = "sha256-RgW2cZSumJj0TtwJrQyC2tGpdEy5I4asR527/IrMMDQ=";
   };
 
   build-system = [ setuptools ];
@@ -43,7 +44,7 @@ buildPythonPackage rec {
     protobuf
   ] ++ google-api-core.optional-dependencies.grpc;
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     libcst = [ libcst ];
   };
 
