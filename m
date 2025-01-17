From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: 2.13.5 -> 2.14.4
Date: Fri, 17 Jan 2025 22:24:16 +0000
Message-ID: <374655.patch.34f826a66c38@nixpkgs.nixlore.dev>
In-Reply-To: <374655@nixpkgs.nixlore.dev>
References: <374655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374655/commits/34f826a66c386477d9250b87a03051e2aafb6790
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index a013bc8f608d..5e517c07bd74 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   buildNpmPackage,
   nodejs_20,
   nixosTests,
@@ -26,15 +25,14 @@
   nltk-data,
   xorg,
 }:
-
 let
-  version = "2.13.5";
+  version = "2.14.4";
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-AVfm5tC2+hTdEv0ildEj0El1M/sF7ftkEn3pUkG1O7Q=";
+    tag = "v${version}";
+    hash = "sha256-asjTRjEMnJcmyAZNZQ+VxXeyGc+j0j1JAAOrOaQ7ma4=";
   };
 
   # subpath installation is broken with uvicorn >= 0.26
@@ -88,7 +86,7 @@ let
       cd src-ui
     '';
 
-    npmDepsHash = "sha256-pBCWcdCTQh0N4pRLBWLZXybuhpiat030xvPZ5z7CUJ0=";
+    npmDepsHash = "sha256-JUmYSHHrNWpJNp01Er2zMgiVVIIOAC+QlKw1HAjD7/E=";
 
     nativeBuildInputs =
       [
@@ -138,14 +136,6 @@ python.pkgs.buildPythonApplication rec {
 
   inherit version src;
 
-  patches = [
-    (fetchpatch2 {
-      name = "ocrmypdf-16.6-compat.patch";
-      url = "https://github.com/paperless-ngx/paperless-ngx/commit/d1f255a22ea53712cb9101277ec57ea1976f9c02.patch?full_index=1";
-      hash = "sha256-V2nnNeNCcfSrjOttQ5rgDj7gnxpfpBPVeDDnMea0C3U=";
-    })
-  ];
-
   postPatch = ''
     # pytest-xdist with to many threads makes the tests flaky
     if (( $NIX_BUILD_CORES > 4)); then
@@ -215,6 +205,7 @@ python.pkgs.buildPythonApplication rec {
       whoosh
       zxing-cpp
     ]
+    ++ django-allauth.optional-dependencies.mfa
     ++ django-allauth.optional-dependencies.socialaccount
     ++ redis.optional-dependencies.hiredis
     ++ uvicorn.optional-dependencies.standard;
