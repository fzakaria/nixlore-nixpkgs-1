From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python3Packages.google-auth-oauthlib: build from source, add maintainer
Date: Sun, 18 May 2025 03:08:31 +0000
Message-ID: <408226.patch.91cc003403be@nixpkgs.nixlore.dev>
In-Reply-To: <408226@nixpkgs.nixlore.dev>
References: <408226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408226/commits/91cc003403beb825354c03b6ce4402572449232a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-auth-oauthlib/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
index e70ffa46a06d..fb647e2dd9de 100644
--- a/pkgs/development/python-modules/google-auth-oauthlib/default.nix
+++ b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   google-auth,
   requests-oauthlib,
@@ -16,10 +16,11 @@ buildPythonPackage rec {
   version = "1.2.1";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "google_auth_oauthlib";
-    inherit version;
-    hash = "sha256-r9DK0JKi6qU82OgphVfW3hA0xstKdAUAtTV7ZIr5cmM=";
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "google-auth-library-python-oauthlib";
+    rev = "v${version}";
+    sha256 = "sha256-4r97X3N6RG51d1uVaNGM+8WKg0b9YmalhK+7Qhxkd0M=";
   };
 
   build-system = [ setuptools ];
@@ -57,7 +58,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/GoogleCloudPlatform/google-auth-library-python-oauthlib";
     changelog = "https://github.com/googleapis/google-auth-library-python-oauthlib/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ terlar ];
+    maintainers = with lib.maintainers; [ sarahec terlar ];
     mainProgram = "google-oauthlib-tool";
   };
 }
