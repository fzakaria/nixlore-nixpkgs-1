From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.sentry-sdk: 1.45.1 -> 2.25.0
Date: Sun, 20 Apr 2025 21:25:27 +0000
Message-ID: <400392.patch.24bb48919bd9@nixpkgs.nixlore.dev>
In-Reply-To: <400392@nixpkgs.nixlore.dev>
References: <400392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400392/commits/24bb48919bd9710e0b942ba16355fa873d3a002f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/package.nix                | 2 +-
 pkgs/by-name/pr/pretix/package.nix                   | 2 --
 pkgs/by-name/we/weblate/package.nix                  | 1 -
 pkgs/development/python-modules/swh-core/default.nix | 4 ++--
 pkgs/development/python-modules/wandb/default.nix    | 4 ++--
 pkgs/top-level/python-packages.nix                   | 2 +-
 6 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index b6b1a3b465da..c8c7410d8d4c 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -278,7 +278,7 @@ let
             pyyaml
             requests-oauthlib
             scim2-filter-parser
-            sentry-sdk_2
+            sentry-sdk
             service-identity
             setproctitle
             structlog
diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index cb6a67f343f2..e107b60f95be 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -46,8 +46,6 @@ let
       };
 
       pretix-plugin-build = self.callPackage ./plugin-build.nix { };
-
-      sentry-sdk = super.sentry-sdk_2;
     };
   };
 
diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index d0ba6ade99bb..08eff3ae9e67 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -17,7 +17,6 @@ let
   python = python3.override {
     packageOverrides = final: prev: {
       django = prev.django_5;
-      sentry-sdk = prev.sentry-sdk_2;
       djangorestframework = prev.djangorestframework.overridePythonAttrs (old: {
         # https://github.com/encode/django-rest-framework/discussions/9342
         disabledTests = (old.disabledTests or [ ]) ++ [ "test_invalid_inputs" ];
diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index aa0ca05d0318..c56bbba926f7 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -9,7 +9,7 @@
   python-magic,
   pyyaml,
   requests,
-  sentry-sdk_2,
+  sentry-sdk,
   tenacity,
   setuptools,
   setuptools-scm,
@@ -65,7 +65,7 @@ buildPythonPackage rec {
     python-magic
     pyyaml
     requests
-    sentry-sdk_2
+    sentry-sdk
     tenacity
   ];
 
diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index ff06d4e43051..524f49e5a7ef 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -28,7 +28,7 @@
   pydantic,
   pyyaml,
   requests,
-  sentry-sdk_2,
+  sentry-sdk,
   setproctitle,
   setuptools,
   pythonOlder,
@@ -188,7 +188,7 @@ buildPythonPackage rec {
       pydantic
       pyyaml
       requests
-      sentry-sdk_2
+      sentry-sdk
       setproctitle
       # setuptools is necessary since pkg_resources is required at runtime.
       setuptools
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0245f230c105..edd7cda0d495 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15579,7 +15579,7 @@ self: super: with self; {
 
   sentinels = callPackage ../development/python-modules/sentinels { };
 
-  sentry-sdk = sentry-sdk_1;
+  sentry-sdk = sentry-sdk_2;
 
   sentry-sdk_1 = callPackage ../development/python-modules/sentry-sdk/1.nix { };
 
