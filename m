From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerdns-admin: unbreak by downgrading deps
Date: Fri, 03 Nov 2023 00:02:34 +0000
Message-ID: <265116.patch.c321b54570de@nixpkgs.nixlore.dev>
In-Reply-To: <265116@nixpkgs.nixlore.dev>
References: <265116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265116/commits/c321b54570def7c330b9da4abc713012f8d7ddb3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/powerdns-admin/default.nix     | 58 ++++++++++++++++++-
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/powerdns-admin/default.nix b/pkgs/applications/networking/powerdns-admin/default.nix
index 1e89c1b2cb46..757a9b2ec6c4 100644
--- a/pkgs/applications/networking/powerdns-admin/default.nix
+++ b/pkgs/applications/networking/powerdns-admin/default.nix
@@ -1,4 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, fetchYarnDeps, mkYarnPackage, nixosTests, writeText, python3 }:
+{ lib
+, stdenv
+, fetchpatch
+, fetchFromGitHub
+, fetchPypi
+, fetchYarnDeps
+, mkYarnPackage
+, nixosTests
+, writeText
+, python3
+}:
 
 let
   version = "0.4.1";
@@ -9,7 +19,51 @@ let
     hash = "sha256-AwqEcAPD1SF1Ma3wtH03mXlTywM0Q19hciCmTtlr3gk=";
   };
 
-  python = python3;
+  # https://github.com/PowerDNS-Admin/PowerDNS-Admin/issues/1686
+  python = python3.override {
+    self = python;
+    packageOverrides = final: prev: {
+      werkzeug = prev.werkzeug.overridePythonAttrs rec {
+        version = "2.2.3";
+        format = "setuptools";
+        src = fetchPypi {
+          pname = "Werkzeug";
+          inherit version;
+          hash = "sha256-LhzMlBfU2jWLnebxdOOsCUOR6h1PvvLWZ4ZdgZ39Cv4=";
+        };
+      };
+      flask = prev.flask.overridePythonAttrs rec {
+        version = "2.2.5";
+        format = "setuptools";
+        src = fetchPypi {
+          pname = "Flask";
+          inherit version;
+          hash = "sha256-7e6bCn/yZiG9WowQ/0hK4oc3okENmbC7mmhQx/uXeqA=";
+        };
+      };
+      flask-seasurf = prev.flask-seasurf.overridePythonAttrs {
+        meta.broken = false; # is only broken on flask 2.3+
+      };
+      httpbin = prev.httpbin.overridePythonAttrs (old: rec {
+        version = "0.7.0";
+        format = "setuptools";
+        src = fetchPypi {
+          pname = "httpbin";
+          inherit version;
+          hash = "sha256-y7N3kMkVdfTxV1f0KtQdn3KesifV7b6J5OwXVIbbjfo=";
+        };
+        propagatedBuildInputs = old.propagatedBuildInputs ++ [ prev.brotlipy ];
+        patches = [
+          (fetchpatch {
+            # Replaces BaseResponse class with Response class for Werkezug 2.1.0 compatibility
+            # https://github.com/postmanlabs/httpbin/pull/674
+            url = "https://github.com/postmanlabs/httpbin/commit/5cc81ce87a3c447a127e4a1a707faf9f3b1c9b6b.patch";
+            hash = "sha256-SbEWjiqayMFYrbgAPZtSsXqSyCDUz3z127XgcKOcrkE=";
+          })
+        ];
+      });
+    };
+  };
 
   pythonDeps = with python.pkgs; [
     flask flask-assets flask-login flask-sqlalchemy flask-migrate flask-seasurf flask-mail flask-session flask-session-captcha flask-sslify
