From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.home-connect-async: init at 0.8.2
Date: Mon, 19 May 2025 18:06:04 +0000
Message-ID: <408816.patch.06edb5eb1564@nixpkgs.nixlore.dev>
In-Reply-To: <408816@nixpkgs.nixlore.dev>
References: <408816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408816/commits/06edb5eb15644ed368daad5adfe380ac10fe17b3
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-connect-async/default.nix            | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/home-connect-async/default.nix

diff --git a/pkgs/development/python-modules/home-connect-async/default.nix b/pkgs/development/python-modules/home-connect-async/default.nix
new file mode 100644
index 000000000000..dec2083d0248
--- /dev/null
+++ b/pkgs/development/python-modules/home-connect-async/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  aiohttp,
+  aiohttp-sse-client,
+  charset-normalizer,
+  dataclasses-json,
+  oauth2-client,
+}:
+
+buildPythonPackage rec {
+  pname = "home-connect-async";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "home_connect_async";
+    inherit version;
+    hash = "sha256-npVMEiwclKr9HR2M03GNkyJULeLEE9BAnIw8Zoy98nQ=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    aiohttp
+    aiohttp-sse-client
+    charset-normalizer
+    dataclasses-json
+    oauth2-client
+  ];
+
+  pythonImportsCheck = [
+    "home_connect_async"
+  ];
+
+  meta = {
+    description = "Async SDK for BSH Home Connect API";
+    homepage = "https://pypi.org/project/home-connect-async";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ab8a8b3658c..4d67e5e32e0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6390,6 +6390,8 @@ self: super: with self; {
     callPackage ../development/python-modules/home-assistant-chip-wheels { }
   );
 
+  home-connect-async = callPackage ../development/python-modules/home-connect-async { };
+
   homeassistant-stubs = callPackage ../servers/home-assistant/stubs.nix { };
 
   homeconnect = callPackage ../development/python-modules/homeconnect { };
