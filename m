From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.aw-client: refactor
Date: Thu, 16 Jan 2025 06:15:51 +0000
Message-ID: <374232.patch.2ed935096536@nixpkgs.nixlore.dev>
In-Reply-To: <374232@nixpkgs.nixlore.dev>
References: <374232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374232/commits/2ed93509653648922d2ead0c5cc340f371fa8af5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aw-client/default.nix      | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aw-client/default.nix b/pkgs/development/python-modules/aw-client/default.nix
index 13ab29480788..e0fa37d3e20a 100644
--- a/pkgs/development/python-modules/aw-client/default.nix
+++ b/pkgs/development/python-modules/aw-client/default.nix
@@ -11,28 +11,25 @@
   tabulate,
   typing-extensions,
   pytestCheckHook,
-  gitUpdater,
 }:
 
 buildPythonPackage rec {
   pname = "aw-client";
   version = "0.5.15";
+  pyproject = true;
 
-  format = "pyproject";
+  disabled = pythonOlder "3.8";
 
-  # pypi distribution doesn't include tests, so build from source instead
   src = fetchFromGitHub {
     owner = "ActivityWatch";
     repo = "aw-client";
-    rev = "v${version}";
-    sha256 = "sha256-AS29DIfEQ6/vh8idcMMQoGmiRM8MMf3eVQzvNPsXgpA=";
+    tag = "v${version}";
+    hash = "sha256-AS29DIfEQ6/vh8idcMMQoGmiRM8MMf3eVQzvNPsXgpA=";
   };
 
-  disabled = pythonOlder "3.8";
-
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aw-core
     requests
     persist-queue
@@ -54,13 +51,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aw_client" ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
   meta = with lib; {
     description = "Client library for ActivityWatch";
-    mainProgram = "aw-client";
     homepage = "https://github.com/ActivityWatch/aw-client";
-    maintainers = with maintainers; [ huantian ];
+    changelog = "https://github.com/ActivityWatch/aw-client/releases/tag/v${version}";
     license = licenses.mpl20;
+    maintainers = with maintainers; [ huantian ];
+    mainProgram = "aw-client";
   };
 }
