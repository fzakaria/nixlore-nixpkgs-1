From: "Neal Fennimore" <hi@neal.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hass-web-proxy-lib: init at 0.0.7
Date: Tue, 07 Jan 2025 17:38:12 +0000
Message-ID: <371866.patch.02599cffa667@nixpkgs.nixlore.dev>
In-Reply-To: <371866@nixpkgs.nixlore.dev>
References: <371866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371866/commits/02599cffa667c3112aee76749586f9387d5b4728
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hass-web-proxy-lib/default.nix            | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/hass-web-proxy-lib/default.nix

diff --git a/pkgs/development/python-modules/hass-web-proxy-lib/default.nix b/pkgs/development/python-modules/hass-web-proxy-lib/default.nix
new file mode 100644
index 000000000000..bc2584004681
--- /dev/null
+++ b/pkgs/development/python-modules/hass-web-proxy-lib/default.nix
@@ -0,0 +1,66 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  freezegun,
+  home-assistant,
+  lib,
+  mypy,
+  poetry-core,
+  pytest-aiohttp,
+  pytest-asyncio,
+  pytest-cov,
+  pytest-homeassistant-custom-component,
+  pytest-socket,
+  pytest-timeout,
+  pytest,
+  requests-mock,
+  respx,
+  syrupy,
+  toPythonModule,
+}:
+
+buildPythonPackage {
+  pname = "hass-web-proxy-lib";
+  version = "0.0.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dermotduffy";
+    repo = "hass-web-proxy-lib";
+    rev = "f96dfdec6e24275dc83b462a3471d89509f3d42a";
+    hash = "sha256-RJ7XUkgutgnbwZnmV7jtt+Hit7ZM/08hNZWTTEARlNc=";
+  };
+
+  build-system = [ poetry-core ];
+
+  meta = {
+    description = "Home Assistant Web Proxy Library ";
+    homepage = "https://github.com/dermotduffy/hass-web-proxy-lib";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nealfennimore ];
+  };
+
+  buildInputs = [
+    (toPythonModule home-assistant)
+    aiohttp
+    freezegun
+    mypy
+    pytest
+    pytest-aiohttp
+    pytest-asyncio
+    pytest-cov
+    pytest-homeassistant-custom-component
+    pytest-socket
+    pytest-timeout
+    requests-mock
+    respx
+    syrupy
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${pytest}/bin/pytest -p no:sugar
+    runHook postCheck
+  '';
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e66c96daec59..8d3015413cdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5794,6 +5794,8 @@ self: super: with self; {
 
   hass-splunk = callPackage ../development/python-modules/hass-splunk { };
 
+  hass-web-proxy-lib = callPackage ../development/python-modules/hass-web-proxy-lib { };
+
   hassil = callPackage ../development/python-modules/hassil { };
 
   hatasmota = callPackage ../development/python-modules/hatasmota { };
