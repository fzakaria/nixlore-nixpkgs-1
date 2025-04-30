From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garmin-grafana: init at 0.3.0
Date: Wed, 30 Apr 2025 16:55:14 +0000
Message-ID: <403107.patch.f179b6d645a0@nixpkgs.nixlore.dev>
In-Reply-To: <403107@nixpkgs.nixlore.dev>
References: <403107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403107/commits/f179b6d645a0b25ecec3a175b8ce086d54b6f59b
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garmin-grafana/package.nix | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ga/garmin-grafana/package.nix

diff --git a/pkgs/by-name/ga/garmin-grafana/package.nix b/pkgs/by-name/ga/garmin-grafana/package.nix
new file mode 100644
index 000000000000..262c1adaf30e
--- /dev/null
+++ b/pkgs/by-name/ga/garmin-grafana/package.nix
@@ -0,0 +1,54 @@
+{
+  fetchFromGitHub,
+  python3Packages,
+  lib,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "garmin-grafana";
+  version = "0.3.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "arpanghosh8453";
+    repo = "garmin-grafana";
+    tag = "v${version}";
+    hash = "sha256-nuVT6LK9KIs/FwUbdfI4xpKru4jfAyj1/vmk7ji43zk=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    fitparse
+    garminconnect
+    influxdb
+    influxdb3-python
+    python-dotenv
+  ];
+
+  doCheck = false; # there are no tests
+
+  dontCheckRuntimeDeps = true;
+
+  postInstall = ''
+    install -Dt $out/share/grafana-dashboards -m644 Grafana_Dashboard/Garmin-Grafana-Dashboard.json
+  '';
+
+  passthru.grafana-dashboard = "${placeholder "out"}/share/grafana-dashboards/Garmin-Grafana-Dashboard.json";
+
+  meta = {
+    description = "Export Garmin data to InfluxDB";
+    longDescription = ''
+      A Python script to fetch Garmin health data and populate that in an InfluxDB database,
+      for visualizing long-term health trends with Grafana
+    '';
+    homepage = "https://github.com/arpanghosh8453/garmin-grafana";
+    changelog = "https://github.com/arpanghosh8453/garmin-grafana/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ aciceri ];
+    mainProgram = "garmin-fetch";
+    platforms = lib.platforms.linux;
+  };
+}
