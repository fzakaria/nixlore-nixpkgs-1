From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] home-assistant-custom-lovelace-modules.weather-chart-card: init at 2.4.9
Date: Fri, 30 Aug 2024 11:42:24 +0000
Message-ID: <338388.patch.751b475ea563@nixpkgs.nixlore.dev>
In-Reply-To: <338388@nixpkgs.nixlore.dev>
References: <338388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338388/commits/751b475ea563c11655c051abf985eb1eb9e6ee38
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../custom-lovelace-modules/default.nix       |  2 +
 .../weather-chart-card/default.nix            | 39 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
index 5af0caced5ef..b7e56d86aa33 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
@@ -32,5 +32,7 @@
 
   valetudo-map-card = callPackage ./valetudo-map-card { };
 
+  weather-chart-card = callPackage ./weather-chart-card { };
+
   zigbee2mqtt-networkmap = callPackage ./zigbee2mqtt-networkmap { };
 }
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix
new file mode 100644
index 000000000000..6a073fe4731d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+}:
+
+buildNpmPackage rec {
+  pname = "weather-chart-card";
+  version = "2.4.9";
+
+  src = fetchFromGitHub {
+    owner = "mlamberts78";
+    repo = "weather-chart-card";
+    rev = "V${version}";
+    hash = "sha256-1wOIbA1tRlnbWJ/p/wAUpeDnz/Wzu+GmUammJ6VFxHc=";
+  };
+
+  npmDepsHash = "sha256-1HHbOt9HW+zJAhHEDy2V5eYyLv4e3OrUbnzqeJasSng=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/weather-chart-card.js $out/
+    cp -r dist/icons $out/
+    cp -r dist/icons2 $out/
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "weather-chart-card.js";
+
+  meta = with lib; {
+    description = "Custom weather card with charts";
+    homepage = "https://github.com/mlamberts78/weather-chart-card";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.all;
+  };
+}
