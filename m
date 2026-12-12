From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.tantivy: 0.26.2 -> 0.27.0
Date: Sat, 12 Dec 2026 17:54:16 +0000
Message-ID: <601443.patch.93a2b166a239@nixpkgs.nixlore.dev>
In-Reply-To: <601443@nixpkgs.nixlore.dev>
References: <601443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601443/commits/93a2b166a23912a48f19e9398ed77454587647cd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix           | 8 +++-----
 pkgs/development/python-modules/tantivy/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index cd6c78b996ed..42431d4575d5 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -83,16 +83,14 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
-    "django-allauth"
+    "celery"
     "python-ipware"
     "redis"
-    "regex"
-    "torch"
-    "turbohtml"
+    "sqlite-vec"
     # requested by maintainer
+    "filelock"
     "imap-tools"
     "ocrmypdf"
-    "filelock"
   ];
 
   dependencies =
diff --git a/pkgs/development/python-modules/tantivy/default.nix b/pkgs/development/python-modules/tantivy/default.nix
index f16a190e7696..6e309ea707f7 100644
--- a/pkgs/development/python-modules/tantivy/default.nix
+++ b/pkgs/development/python-modules/tantivy/default.nix
@@ -15,19 +15,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tantivy";
-  version = "0.26.2";
+  version = "0.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "quickwit-oss";
     repo = "tantivy-py";
     tag = finalAttrs.version;
-    hash = "sha256-yxRwN4rR9RQKvXxPcg1bTOfmtt9bV4y8dMn54qKuUi8=";
+    hash = "sha256-S3wB5etg9ZPSCXLqEeMCjWHvXr8IhVFZMiBXebG4cV0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-uzhP5DoAiZ9cUuxmE9l805q26XHZh70eREFqpxHEIWg=";
+    hash = "sha256-ICz3hRuE5gNv73ea8iWK+5TDavgI4r6Pv2NGugPFork=";
   };
 
   nativeBuildInputs = [
