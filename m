From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-session2: init at 1.3.1
Date: Tue, 08 Jul 2025 15:48:57 +0000
Message-ID: <423519.patch.1968d347352c@nixpkgs.nixlore.dev>
In-Reply-To: <423519@nixpkgs.nixlore.dev>
References: <423519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423519/commits/1968d347352ca0d7ed9ed6d6dcebc0c2cf4babb6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/flask-session2/default.nix | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-session2/default.nix

diff --git a/pkgs/development/python-modules/flask-session2/default.nix b/pkgs/development/python-modules/flask-session2/default.nix
new file mode 100644
index 000000000000..7a3457e97a47
--- /dev/null
+++ b/pkgs/development/python-modules/flask-session2/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  cachelib,
+  flask,
+  pytz,
+
+  # tests
+  elasticsearch,
+  flask-sqlalchemy,
+  peewee,
+  pymemcache,
+  pymongo,
+  pytestCheckHook,
+  redis,
+  redisTestHook,
+}:
+
+buildPythonPackage rec {
+  pname = "flask-session2";
+  version = "1.3.1";
+  pyproject = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "christopherpickering";
+    repo = "flask-session2";
+    tag = "v${version}";
+    hash = "sha256-kxUuEirUG/jZlygKyQy2Sm7hmB331K2q8vBmcIbp7/s=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    cachelib
+    flask
+    pytz
+  ];
+
+  pythonRelaxDeps = [
+    "cachelib"
+    "flask"
+    "pytz"
+  ];
+
+  nativeCheckInputs = [
+    elasticsearch
+    flask-sqlalchemy
+    peewee
+    pymemcache
+    pymongo
+    pytestCheckHook
+    redis
+    redisTestHook
+  ];
+
+  disabledTests = [
+    "test_elasticsearch_session"
+    "test_flasksqlalchemy_session"
+    "test_flasksqlalchemy_session_with_signer"
+    "test_memcached_session"
+    "test_mongodb_session"
+    "test_session_use_signer"
+  ];
+
+  pythonImportsCheck = [ "flask_session" ];
+
+  meta = {
+    description = "Flask extension that adds support for server-side sessions";
+    homepage = "https://github.com/christopherpickering/flask-session2";
+    changelog = "https://github.com/christopherpickering/flask-session2/releases/tag/${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a5fa59e59dc..e572ba0dc0c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5252,6 +5252,8 @@ self: super: with self; {
 
   flask-session-captcha = callPackage ../development/python-modules/flask-session-captcha { };
 
+  flask-session2 = callPackage ../development/python-modules/flask-session2 { };
+
   flask-simpleldap = callPackage ../development/python-modules/flask-simpleldap { };
 
   flask-sock = callPackage ../development/python-modules/flask-sock { };
