From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-speech: 2.32.0 -> 2.33.0
Date: Sat, 21 Jun 2025 03:18:37 +0000
Message-ID: <418609.patch.14ca9b997a5e@nixpkgs.nixlore.dev>
In-Reply-To: <418609@nixpkgs.nixlore.dev>
References: <418609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418609/commits/14ca9b997a5ebb18f072a33e2f42c32015fc5864
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-speech/default.nix          | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-speech/default.nix b/pkgs/development/python-modules/google-cloud-speech/default.nix
index 66b485a8bfbe..afba3e88cdd3 100644
--- a/pkgs/development/python-modules/google-cloud-speech/default.nix
+++ b/pkgs/development/python-modules/google-cloud-speech/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   google-api-core,
+  google-auth,
   mock,
   proto-plus,
   protobuf,
@@ -14,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-speech";
-  version = "2.32.0";
+  version = "2.33.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,13 +23,14 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "google_cloud_speech";
     inherit version;
-    hash = "sha256-icJhixMdMQxsAOfATSkP+ppdaMIBkQMHZqdzeFDwTnc=";
+    hash = "sha256-/QhRG1Ek/ap2jXGkBU6EpdjrAlMctvhPMRwDh+oTFO0=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     google-api-core
+    google-auth
     proto-plus
     protobuf
   ] ++ google-api-core.optional-dependencies.grpc;
