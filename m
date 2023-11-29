From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.gotenberg-client: init at 0.3.0
Date: Wed, 29 Nov 2023 20:33:16 +0000
Message-ID: <271025.patch.e44b3f0c85d3@nixpkgs.nixlore.dev>
In-Reply-To: <271025@nixpkgs.nixlore.dev>
References: <271025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271025/commits/e44b3f0c85d3e09d2a6a161fadf75351bf76c7e3
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gotenberg-client/default.nix              | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/gotenberg-client/default.nix

diff --git a/pkgs/development/python-modules/gotenberg-client/default.nix b/pkgs/development/python-modules/gotenberg-client/default.nix
new file mode 100644
index 000000000000..751d0b742787
--- /dev/null
+++ b/pkgs/development/python-modules/gotenberg-client/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, hatchling
+, httpx
+, typing-extensions
+}:
+buildPythonPackage rec {
+  pname = "gotenberg-client";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "stumpylog";
+    repo = "gotenberg-client";
+    rev = "refs/tags/${version}";
+    hash = "sha256-xgkpVvklZrew+XOoqFKcbuDsTVfDda67R6YIxR3kzS8=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    httpx
+  ] ++ lib.optionals (pythonOlder "3.11") [
+    typing-extensions
+  ] ++ httpx.optional-dependencies.http2;
+
+  pythonImportsCheck = [
+    "gotenberg_client"
+  ];
+
+  meta = with lib; {
+    description = "A Python client for interfacing with the Gotenberg API";
+    homepage = "https://github.com/stumpylog/gotenberg-client";
+    changelog = "https://github.com/stumpylog/gotenberg-client/blob/${version}/CHANGELOG.md";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ leona ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83711deeaae2..7658997fbc96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4686,6 +4686,8 @@ self: super: with self; {
 
   googletrans = callPackage ../development/python-modules/googletrans { };
 
+  gotenberg-client = callPackage ../development/python-modules/gotenberg-client { };
+
   gorilla = callPackage ../development/python-modules/gorilla { };
 
   govee-ble = callPackage ../development/python-modules/govee-ble { };
