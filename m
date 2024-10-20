From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stravaweblib: init at 0.0.8
Date: Sun, 20 Oct 2024 15:49:13 +0000
Message-ID: <350041.patch.f12a3771ac27@nixpkgs.nixlore.dev>
In-Reply-To: <350041@nixpkgs.nixlore.dev>
References: <350041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350041/commits/f12a3771ac270d1abb197936232061ddb0129301
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stravaweblib/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/stravaweblib/default.nix

diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
new file mode 100644
index 000000000000..210b62755add
--- /dev/null
+++ b/pkgs/development/python-modules/stravaweblib/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # setuptools
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  stravalib,
+  beautifulsoup4,
+}:
+
+buildPythonPackage rec {
+  pname = "stravaweblib";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "pR0Ps";
+    repo = "stravaweblib";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-v54UeRjhoH0GN2AVFKRjqKJ6BYUXVATe2qoDk9P48oU=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    stravalib
+    beautifulsoup4
+  ];
+
+  pythonImportsCheck = [ "stravaweblib" ];
+
+  meta = {
+    description = "Python library for extending the Strava v3 API using web scraping";
+    homepage = "https://github.com/pR0Ps/stravaweblib";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ stv0g ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b4ce7eebdcc..be5dda3a72d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15086,6 +15086,8 @@ self: super: with self; {
 
   stravalib = callPackage ../development/python-modules/stravalib { };
 
+  stravaweblib = callPackage ../development/python-modules/stravaweblib { };
+
   strawberry-graphql = callPackage ../development/python-modules/strawberry-graphql { };
 
   strct = callPackage ../development/python-modules/strct { };
