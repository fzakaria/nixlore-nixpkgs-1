From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/99] python313Packages.kotsu: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:02:31 +0000
Message-ID: <413119.patch.8d5e6878b3e1@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/8d5e6878b3e1a82e4ec3b4b8da66b7de0d206d63
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kotsu/default.nix           |  4 ++--
 .../kotsu/disable-pytest-coverage-flags.patch  | 18 ------------------
 2 files changed, 2 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/kotsu/disable-pytest-coverage-flags.patch

diff --git a/pkgs/development/python-modules/kotsu/default.nix b/pkgs/development/python-modules/kotsu/default.nix
index 9add6e9733a3..30063a80fd65 100644
--- a/pkgs/development/python-modules/kotsu/default.nix
+++ b/pkgs/development/python-modules/kotsu/default.nix
@@ -6,6 +6,7 @@
   pandas,
   typing-extensions,
   pytestCheckHook,
+  pytest-cov-stub,
   pytest-mock,
   scikit-learn,
 }:
@@ -24,8 +25,6 @@ buildPythonPackage rec {
     hash = "sha256-V5OkgiLUTRNbNt6m94+aYUZd9Nw+/60LfhrqqdFhiUw=";
   };
 
-  patches = [ ./disable-pytest-coverage-flags.patch ];
-
   propagatedBuildInputs = [
     pandas
     typing-extensions
@@ -33,6 +32,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     pytest-mock
     scikit-learn
   ];
diff --git a/pkgs/development/python-modules/kotsu/disable-pytest-coverage-flags.patch b/pkgs/development/python-modules/kotsu/disable-pytest-coverage-flags.patch
deleted file mode 100644
index f035ab0e6553..000000000000
--- a/pkgs/development/python-modules/kotsu/disable-pytest-coverage-flags.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/setup.cfg b/setup.cfg
-index 3ab277a..b253e18 100644
---- a/setup.cfg
-+++ b/setup.cfg
-@@ -50,13 +50,6 @@ convention = google
- add_ignore = D105, D107
- #add_ignore = D100,D101,D102,D103,D104,D200 - start with no ignored errors and add as required
- 
--[tool:pytest]
--addopts = --cov=./kotsu --cov-report xml --cov-report term
--
--[coverage:run]
--# Omit auto-generated versioneer file from test coverage
--omit = kotsu/_version.py
--
- [versioneer]
- VCS = git
- style = pep440
