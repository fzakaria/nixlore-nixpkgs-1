From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.snowplow-tracker: init at 1.0.4
Date: Tue, 11 Feb 2025 23:44:15 +0000
Message-ID: <381309.patch.93564701bd09@nixpkgs.nixlore.dev>
In-Reply-To: <381309@nixpkgs.nixlore.dev>
References: <381309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381309/commits/93564701bd098ce8d0031c3836e3677c1f978271
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snowplow-tracker/default.nix              | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/snowplow-tracker/default.nix

diff --git a/pkgs/development/python-modules/snowplow-tracker/default.nix b/pkgs/development/python-modules/snowplow-tracker/default.nix
new file mode 100644
index 000000000000..4986676b96e6
--- /dev/null
+++ b/pkgs/development/python-modules/snowplow-tracker/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  freezegun,
+  httmock,
+  lib,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  types-requests,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "snowplow-tracker";
+  version = "1.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "snowplow";
+    repo = "snowplow-python-tracker";
+    tag = version;
+    hash = "sha256-JYAmVW/+MK0XadF/Mjm3YX+ruSF/SBg0B7IMFz/G+X0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    types-requests
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "snowplow_tracker" ];
+
+  nativeCheckInputs = [
+    httmock
+    freezegun
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/snowplow/snowplow-python-tracker/releases/tag/${src.tag}";
+    description = "Add analytics to your Python and Django apps, webapps and games";
+    homepage = "https://github.com/snowplow/snowplow-python-tracker";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c8a9c3e0318..9021649ea7e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15222,6 +15222,8 @@ self: super: with self; {
 
   snowflake-sqlalchemy = callPackage ../development/python-modules/snowflake-sqlalchemy { };
 
+  snowplow-tracker = callPackage ../development/python-modules/snowplow-tracker { };
+
   snscrape = callPackage ../development/python-modules/snscrape { };
 
   snuggs = callPackage ../development/python-modules/snuggs { };
