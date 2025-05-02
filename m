From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python313Packages.pyrate-limiter: 2.10.0 -> 3.7.0
Date: Fri, 02 May 2025 15:57:27 +0000
Message-ID: <403659.patch.afadaa55d079@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/afadaa55d079fa1aa74dc4a9110e4797bd9300d9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vutran1710/PyrateLimiter/blob/v3.7.0/CHANGELOG.md
---
 .../python-modules/pyrate-limiter/default.nix | 46 +++++++++++++++----
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyrate-limiter/default.nix b/pkgs/development/python-modules/pyrate-limiter/default.nix
index 9003ad79c530..b1d990f513aa 100644
--- a/pkgs/development/python-modules/pyrate-limiter/default.nix
+++ b/pkgs/development/python-modules/pyrate-limiter/default.nix
@@ -2,29 +2,55 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  filelock,
   poetry-core,
+  postgresql,
+  postgresqlTestHook,
+  psycopg,
+  psycopg-pool,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-xdist,
+  redis,
+  redisTestHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyrate-limiter";
-  version = "2.10.0";
-  format = "pyproject";
+  version = "3.7.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vutran1710";
     repo = "PyrateLimiter";
-    rev = "v${version}";
-    hash = "sha256-CPusPeyTS+QyWiMHsU0ii9ZxPuizsqv0wQy3uicrDw0=";
+    tag = "v${version}";
+    hash = "sha256-oNwFxH75TJm0iJSbLIO8SlIih72ImlHIhUW7GjOEorw=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  postPatch = ''
+    # tests cause too many connections to the postgres server and crash/timeout
+    sed -i "/create_postgres_bucket,/d" tests/conftest.py
+  '';
 
-  pythonImportsCheck = [ "pyrate_limiter" ];
+  build-system = [ poetry-core ];
+
+  optional-dependencies = {
+    all = [
+      filelock
+      redis
+      psycopg
+      psycopg-pool
+    ];
+  };
 
-  # The only consumer of this is Lutris (via python-moddb), and it requires 2.x,
-  # so don't auto-update it and break Lutris every python-updates.
-  # FIXME: remove when python-moddb updates.
-  passthru.skipBulkUpdate = true;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-xdist
+    redisTestHook
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "pyrate_limiter" ];
 
   meta = with lib; {
     description = "Python Rate-Limiter using Leaky-Bucket Algorimth Family";
