From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.django-registration: init at 5.1.0
Date: Sun, 15 Sep 2024 03:00:15 +0000
Message-ID: <341963.patch.39fc872dac93@nixpkgs.nixlore.dev>
In-Reply-To: <341963@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963/commits/39fc872dac936c76dbad674e8d18d1530c1c05d8
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 .../python-modules/django-registration/default.nix       | 9 +++++++++
 pkgs/top-level/python-packages.nix                       | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
index b2fb52042cf8..f23b079c30e9 100644
--- a/pkgs/development/python-modules/django-registration/default.nix
+++ b/pkgs/development/python-modules/django-registration/default.nix
@@ -6,6 +6,11 @@
   confusable-homoglyphs,
   coverage,
   django,
+  fetchFromGitHub,
+  nox,
+  pdm-backend,
+  pythonAtLeast,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -13,6 +18,8 @@ buildPythonPackage rec {
   version = "5.1.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.9" || pythonAtLeast "3.13";
+
   src = fetchFromGitHub {
     owner = "ubernostrum";
     repo = "django-registration";
@@ -24,11 +31,13 @@ buildPythonPackage rec {
 
   dependencies = [
     confusable-homoglyphs
+    django
   ];
 
   nativeCheckInputs = [
     coverage
     django
+    nox
   ];
 
   installCheckPhase = ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6f0da38edec..a99df01cc9e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3981,6 +3981,8 @@ self: super: with self; {
 
   django-pydantic-field = callPackage ../development/python-modules/django-pydantic-field { };
 
+  django-registration = callPackage ../development/python-modules/django-registration { };
+
   django-q2 = callPackage ../development/python-modules/django-q2 { };
 
   django-ranged-response = callPackage ../development/python-modules/django-ranged-response { };
