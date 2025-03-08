From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqtt-exporter: 1.6.1 -> 1.7.0
Date: Sat, 08 Mar 2025 11:09:18 +0000
Message-ID: <388176.patch.349fdcd74517@nixpkgs.nixlore.dev>
In-Reply-To: <388176@nixpkgs.nixlore.dev>
References: <388176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388176/commits/349fdcd745173d0a6df586b86f67f492e6a5e070
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mq/mqtt-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mq/mqtt-exporter/package.nix b/pkgs/by-name/mq/mqtt-exporter/package.nix
index 47464ffe1f9a..aa89deb73a48 100644
--- a/pkgs/by-name/mq/mqtt-exporter/package.nix
+++ b/pkgs/by-name/mq/mqtt-exporter/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "mqtt-exporter";
-  version = "1.6.1";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kpetremann";
     repo = "mqtt-exporter";
     tag = "v${version}";
-    hash = "sha256-XTgnD3H48KKclPhfmBPiWQPaJkfiBxjq2YQusOPLFJQ=";
+    hash = "sha256-aEuwJeNMB6sou6oyAwCj11lOdMCjCyEsrDcMF/pHzcg=";
   };
 
   pythonRelaxDeps = [ "prometheus-client" ];
@@ -35,7 +35,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Generic MQTT Prometheus exporter for IoT";
     homepage = "https://github.com/kpetremann/mqtt-exporter";
-    changelog = "https://github.com/kpetremann/mqtt-exporter/releases/tag/v${version}";
+    changelog = "https://github.com/kpetremann/mqtt-exporter/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "mqtt-exporter";
