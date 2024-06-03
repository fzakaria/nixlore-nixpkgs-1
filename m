From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.prometheus-fastapi-instrumentator: init at 7.0.0
Date: Mon, 03 Jun 2024 20:10:16 +0000
Message-ID: <317014.patch.fdcb3bc46dfd@nixpkgs.nixlore.dev>
In-Reply-To: <317014@nixpkgs.nixlore.dev>
References: <317014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317014/commits/fdcb3bc46dfd65f73ecd21962e978b318642a965
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix

diff --git a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
new file mode 100644
index 000000000000..9ec29ff80bca
--- /dev/null
+++ b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, devtools
+, fastapi
+, httpx
+, poetry-core
+, prometheus-client
+, requests
+, starlette
+}:
+
+buildPythonPackage rec {
+  pname = "prometheus-fastapi-instrumentator";
+  version = "7.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "trallnag";
+    repo = "prometheus-fastapi-instrumentator";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yvKdhQdbY0+jEc8TEHNNgtdnqE0abnd4MN/JZFQwQ2E=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    prometheus-client
+    starlette
+  ];
+
+  nativeCheckInputs = [
+    devtools
+    fastapi
+    httpx
+    pytestCheckHook
+    requests
+  ];
+
+  pythonImportsCheck = [ "prometheus_fastapi_instrumentator" ];
+
+  meta = {
+    description = "Instrument FastAPI with Prometheus metrics";
+    homepage = "https://github.com/trallnag/prometheus-fastapi-instrumentator";
+    changelog = "https://github.com/trallnag/prometheus-fastapi-instrumentator/blob/${src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [ isc bsd3 ];
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.linux;  # numerous test failures on Darwin
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 760148562c87..c8b99d62d351 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10400,6 +10400,8 @@ self: super: with self; {
 
   prometheus-client = callPackage ../development/python-modules/prometheus-client { };
 
+  prometheus-fastapi-instrumentator = callPackage ../development/python-modules/prometheus-fastapi-instrumentator { };
+
   prometheus-flask-exporter = callPackage ../development/python-modules/prometheus-flask-exporter { };
 
   prometrix = callPackage ../development/python-modules/prometrix { };
