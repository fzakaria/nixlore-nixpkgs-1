From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-qbittorrent-exporter: init
Date: Wed, 03 Jul 2024 15:04:27 +0000
Message-ID: <324360.patch.53ff56e842dc@nixpkgs.nixlore.dev>
In-Reply-To: <324360@nixpkgs.nixlore.dev>
References: <324360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324360/commits/53ff56e842dc87890c0d0d34d3b7ad7de52bff79
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 38 +++++++++++++++++++
 .../source-info.json                          |  4 ++
 .../prometheus-qbittorrent-exporter/update.sh | 19 ++++++++++
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
 create mode 100644 pkgs/by-name/pr/prometheus-qbittorrent-exporter/source-info.json
 create mode 100755 pkgs/by-name/pr/prometheus-qbittorrent-exporter/update.sh

diff --git a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
new file mode 100644
index 000000000000..0697ff25d40b
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, python3
+, fetchPypi
+, sourceInfo ? builtins.fromJSON (builtins.readFile ./source-info.json)
+}:
+python3.pkgs.buildPythonApplication {
+  pname = "prometheus-qbittorrent-exporter";
+  version = sourceInfo.version;
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "prometheus_qbittorrent_exporter";
+    inherit (sourceInfo) version;
+    hash = "sha256:${sourceInfo.sha256}";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.pdm-backend
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    prometheus-client
+    python-json-logger
+    qbittorrent-api
+  ];
+
+  pythonImportsCheck = [ "qbittorrent_exporter" ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Prometheus exporter for qbittorrent";
+    homepage = "https://pypi.org/project/prometheus-qbittorrent-exporter";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ];
+    mainProgram = "prometheus-qbittorrent-exporter";
+  };
+}
diff --git a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/source-info.json b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/source-info.json
new file mode 100644
index 000000000000..2668aa426745
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/source-info.json
@@ -0,0 +1,4 @@
+{
+  "version": "1.5.1",
+  "sha256": "3faf451ff89ab1e2c0ec26a62912093c72cbe896100764148867ac1a35337f12"
+}
diff --git a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/update.sh b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/update.sh
new file mode 100755
index 000000000000..becd871f7827
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/update.sh
@@ -0,0 +1,19 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash --pure -p curl jq cacert
+
+set -euo pipefail
+
+# https://stackoverflow.com/a/246128
+SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
+
+info=$(curl -LsSf https://pypi.python.org/pypi/prometheus_qbittorrent_exporter/json)
+
+version=$(jq -r .info.version <<< "$info")
+sha256=$(jq -r '.urls[] | select(.packagetype == "sdist") | .digests.sha256' <<< "$info")
+
+jq -n \
+    --arg version "$version" \
+    --arg sha256 "$sha256" \
+    '$ARGS.named' \
+    | tee "$SCRIPT_DIR"/source-info.json 1>&2
+
