From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glitchtip: apply patch to remove symbolic override
Date: Thu, 10 Jul 2025 23:41:10 +0000
Message-ID: <424185.patch.63ccb82009ce@nixpkgs.nixlore.dev>
In-Reply-To: <424185@nixpkgs.nixlore.dev>
References: <424185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424185/commits/63ccb82009ced94a7414c55b3c80621dc86fc9b7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24e22d18cc56c8eb2f79a193378127e8e233c4ec)
---
 pkgs/by-name/gl/glitchtip/package.nix | 31 ++++++++++-----------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index 637ede9fb8c3..9b9b45897a71 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -2,9 +2,8 @@
   lib,
   python313,
   fetchFromGitLab,
-  fetchFromGitHub,
+  fetchpatch,
   fetchPypi,
-  rustPlatform,
   callPackage,
   stdenv,
   makeWrapper,
@@ -28,24 +27,6 @@ let
         # checks are failing with django 5
         doCheck = false;
       };
-      symbolic = prev.symbolic.overridePythonAttrs rec {
-        version = "10.2.1";
-        src = fetchFromGitHub {
-          owner = "getsentry";
-          repo = "symbolic";
-          tag = version;
-          hash = "sha256-3u4MTzaMwryGpFowrAM/MJOmnU8M+Q1/0UtALJib+9A=";
-          # the `py` directory is not included in the tarball, so we fetch the source via git instead
-          forceFetchGit = true;
-        };
-        cargoDeps = rustPlatform.fetchCargoVendor {
-          inherit src postPatch;
-          hash = "sha256-cpIVzgcxKfEA5oov6/OaXqknYsYZUoduLTn2qIXGL5U=";
-        };
-        postPatch = ''
-          ln -s ${./symbolic_Cargo.lock} Cargo.lock
-        '';
-      };
     };
   };
 
@@ -58,6 +39,7 @@ let
       brotli
       celery
       celery-batches
+      cxxfilt
       django
       django-allauth
       django-anymail
@@ -112,6 +94,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7ulmrFOy14/Y/8LmKrmBzqrMPuwfdWOGMuhhhYI7+f4=";
   };
 
+  patches = [
+    # update symbolic
+    (fetchpatch {
+      url = "https://gitlab.com/glitchtip/glitchtip-backend/-/merge_requests/1642.patch";
+      excludes = [ "uv.lock" ];
+      hash = "sha256-6x1W/79DBPVQdAFWAozK2TXUoj/oArEuNMrARIeWtIY=";
+    })
+  ];
+
   propagatedBuildInputs = pythonPackages;
 
   nativeBuildInputs = [
