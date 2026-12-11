From: "micash545" <70768913+micash545@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garmin-grafana: 0.5.0 -> 0.6.0
Date: Fri, 11 Dec 2026 19:11:07 +0000
Message-ID: <600962.patch.8e1b3c6a1f22@nixpkgs.nixlore.dev>
In-Reply-To: <600962@nixpkgs.nixlore.dev>
References: <600962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600962/commits/8e1b3c6a1f22133d117296751d35d66299405096
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garmin-grafana/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/garmin-grafana/package.nix b/pkgs/by-name/ga/garmin-grafana/package.nix
index f838cd51c626..43041fffd968 100644
--- a/pkgs/by-name/ga/garmin-grafana/package.nix
+++ b/pkgs/by-name/ga/garmin-grafana/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "garmin-grafana";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arpanghosh8453";
     repo = "garmin-grafana";
     tag = "v${version}";
-    hash = "sha256-NrT4erpdWwqFBUumQdd5GqpmhIayszzkPd8fUgDRwXY=";
+    hash = "sha256-AKm40ruVSlRibxzGkIEvz2FQAQ8ealw4A85TJZgXJz0=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -25,6 +25,7 @@ python3Packages.buildPythonPackage rec {
     garminconnect
     influxdb
     influxdb3-python
+    psycopg
     python-dotenv
   ];
 
@@ -34,6 +35,17 @@ python3Packages.buildPythonPackage rec {
 
   postInstall = ''
     install -Dt $out/share/grafana-dashboards -m644 Grafana_Dashboard/Garmin-Grafana-Dashboard.json
+
+    mkdir -p "$out/bin"
+    rm -f "$out/bin/garmin-fetch"
+    cat > "$out/bin/garmin-fetch" << 'EOF'
+    #!/usr/bin/env python3
+    import runpy
+
+    if __name__ == "__main__":
+        runpy.run_module("garmin_grafana.garmin_fetch", run_name="__main__", alter_sys=True)
+    EOF
+    chmod +x "$out/bin/garmin-fetch"
   '';
 
   passthru.grafana-dashboard = "${placeholder "out"}/share/grafana-dashboards/Garmin-Grafana-Dashboard.json";
