From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-elasticsearch-exporter: init at 1.7.0
Date: Fri, 13 Sep 2024 02:12:46 +0000
Message-ID: <341475.patch.4491e4b44c9d@nixpkgs.nixlore.dev>
In-Reply-To: <341475@nixpkgs.nixlore.dev>
References: <341475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341475/commits/4491e4b44c9de0e5db275e00b0518214094c8655
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-elasticsearch-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-elasticsearch-exporter/package.nix b/pkgs/by-name/pr/prometheus-elasticsearch-exporter/package.nix
new file mode 100644
index 000000000000..7c8718e81b3f
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-elasticsearch-exporter/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "elasticsearch_exporter";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus-community";
+    repo = "elasticsearch_exporter";
+    rev = "v${version}";
+    hash = "sha256-a70huy6J0Ob9LkLuCSVZqJChTo/4cPufbkq1v/QcKE4=";
+  };
+
+  vendorHash = "sha256-5uQfeDRi7EMcUCkXdbNlSe1IUpv6e5ueXtZ4C5SWAmw=";
+
+  meta = with lib; {
+    description = "Elasticsearch stats exporter for Prometheus";
+    mainProgram = "elasticsearch_exporter";
+    homepage = "https://github.com/prometheus-community/elasticsearch_exporter";
+    license = licenses.asl20;
+    maintainers = teams.deshaw.members;
+  };
+}
