From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python311Packages.appthreat-vulnerability-db: migate to pytest-cov-stub
Date: Tue, 06 Aug 2024 22:06:40 +0000
Message-ID: <332843.patch.af1f0a8dd27d@nixpkgs.nixlore.dev>
In-Reply-To: <332843@nixpkgs.nixlore.dev>
References: <332843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332843/commits/af1f0a8dd27deb4ff066cf51c1e8c35598b4dd3b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../appthreat-vulnerability-db/default.nix            | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index bda93dfe5cdf..fc07530ed65f 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -11,6 +11,7 @@
   packageurl-python,
   pydantic,
   pytestCheckHook,
+  pytest-cov-stub,
   pythonOlder,
   rich,
   semver,
@@ -32,11 +33,6 @@ buildPythonPackage rec {
     hash = "sha256-lgt609UDuHTGQTTrpvxNvgUk6GU+TYqwc19dzatI4Io=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail " --cov-report=term-missing --no-cov-on-fail --cov vdb" ""
-  '';
-
   pythonRelaxDeps = [
     "msgpack"
     "semver"
@@ -59,7 +55,10 @@ buildPythonPackage rec {
     tabulate
   ] ++ httpx.optional-dependencies.http2;
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
 
   preCheck = ''
     export HOME=$(mktemp -d);
