From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.versatile-thermostat-ui-card: init at 1.1.2
Date: Sun, 26 Jan 2025 19:55:02 +0000
Message-ID: <377092.patch.966c9e8a21e2@nixpkgs.nixlore.dev>
In-Reply-To: <377092@nixpkgs.nixlore.dev>
References: <377092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377092/commits/966c9e8a21e24487dc9fbf065160fa79e0be388f
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../versatile-thermostat-ui-card/package.nix  | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/versatile-thermostat-ui-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/versatile-thermostat-ui-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/versatile-thermostat-ui-card/package.nix
new file mode 100644
index 000000000000..1d3d7c75aad8
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/versatile-thermostat-ui-card/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "versatile-thermostat-ui-card";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "jmcollin78";
+    repo = "versatile-thermostat-ui-card";
+    rev = "${version}";
+    hash = "sha256-JOm0jQysBtKHjAXtWnjbEn7UPSNLHd95TGfP13WH0Ww=";
+  };
+
+  npmFlags = [ "--legacy-peer-deps" ];
+  npmDepsHash = "sha256-TlJGO0kw3+8ukT1DERp/xDwmeSu0ofP5mqrmXmGcF2M=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    install -m0644 dist/versatile-thermostat-ui-card.js $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/jmcollin78/versatile-thermostat-ui-card/releases/tag/${version}";
+    description = "Home Assistant card for the Versatile Thermostat integration.";
+    homepage = "https://github.com/jmcollin78/versatile-thermostat-ui-card";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pwoelfel ];
+  };
+}
