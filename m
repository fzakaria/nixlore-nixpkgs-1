From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.rucio: init at 32.8.6
Date: Sun, 08 Jun 2025 03:16:29 +0000
Message-ID: <414903.patch.ab4ea4cad2da@nixpkgs.nixlore.dev>
In-Reply-To: <414903@nixpkgs.nixlore.dev>
References: <414903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414903/commits/ab4ea4cad2da82e86b2fab4ff013d6f878a4ca24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit acab3b9488254a7cefda9f501731eacd248bdcba)
---
 .../python-modules/rucio/default.nix          | 114 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 116 insertions(+)
 create mode 100644 pkgs/development/python-modules/rucio/default.nix

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
new file mode 100644
index 000000000000..15ffb3309b94
--- /dev/null
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  alembic,
+  argcomplete,
+  boto3,
+  dogpile-cache,
+  flask,
+  geoip2,
+  gfal2-python,
+  google-auth,
+  jsonschema,
+  oic,
+  paramiko,
+  prometheus-client,
+  pymemcache,
+  python-dateutil,
+  python-magic,
+  redis,
+  requests,
+  sqlalchemy,
+  statsd,
+  stomp-py,
+  tabulate,
+  urllib3,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "rucio";
+  version = "32.8.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rucio";
+    repo = "rucio";
+    tag = version;
+    hash = "sha256-VQQ4gy9occism1WDrlcHnB7b7D5/G68wKct2PhD59FA=";
+  };
+
+  pythonRelaxDeps = [
+    "alembic"
+    "argcomplete"
+    "boto3"
+    "dogpile.cache"
+    "flask"
+    "geoip2"
+    "google-auth"
+    "jsonschema"
+    "oic"
+    "paramiko"
+    "prometheus_client"
+    "python-dateutil"
+    "redis"
+    "requests"
+    "sqlalchemy"
+    "stomp.py"
+    "urllib3"
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    alembic
+    argcomplete
+    boto3
+    dogpile-cache
+    flask
+    geoip2
+    gfal2-python # needed for rucio download
+    google-auth
+    jsonschema
+    oic
+    paramiko
+    prometheus-client
+    pymemcache
+    python-dateutil
+    python-magic
+    redis
+    requests
+    sqlalchemy
+    statsd
+    stomp-py
+    tabulate
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  doCheck = false; # needs a rucio.cfg
+
+  pythonImportsCheck = [ "rucio" ];
+
+  meta = {
+    description = "Tool for Scientific Data Management";
+    homepage = "http://rucio.cern.ch/";
+    changelog = "https://github.com/rucio/rucio/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b09bb30ad54c..686dd2ce6c5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15413,6 +15413,8 @@ self: super: with self; {
 
   rubymarshal = callPackage ../development/python-modules/rubymarshal { };
 
+  rucio = callPackage ../development/python-modules/rucio { };
+
   ruff = callPackage ../development/python-modules/ruff { inherit (pkgs) ruff; };
 
   ruff-api = callPackage ../development/python-modules/ruff-api { };
