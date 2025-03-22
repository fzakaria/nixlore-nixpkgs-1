From: "Seggy Umboh" <seg@seg.gy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elasticsearchPlugins.analysis-smartcn: init at 7.17.16
Date: Sat, 22 Mar 2025 11:19:23 +0000
Message-ID: <392067.patch.a2b599197509@nixpkgs.nixlore.dev>
In-Reply-To: <392067@nixpkgs.nixlore.dev>
References: <392067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392067/commits/a2b59919750951565a440be4294f036ee47023c7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a840e0fe64a05812f1d69f7ba38743b815cb2de6)
---
 pkgs/servers/search/elasticsearch/plugins.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index 5355f7818524..1623bc647f55 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -97,6 +97,24 @@ in
     };
   };
 
+  analysis-smartcn = esPlugin rec {
+    pluginName = "analysis-smartcn";
+    version = esVersion;
+    src = fetchurl {
+      url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
+      hash =
+        if version == "7.17.16" then
+          "sha256-Ym2h7Qe+L4PFhcFjsSBSfXbYoG3PgfaVKXfkaPwvuFM="
+        else
+          throw "unsupported version ${version} for plugin ${pluginName}";
+    };
+    meta = with lib; {
+      homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/analysis-smartcn";
+      description = "Smart Chinese Analysis plugin integrates Lucene Smart Chinese analysis module into Elasticsearch";
+      license = licenses.asl20;
+    };
+  };
+
   discovery-ec2 = esPlugin rec {
     pluginName = "discovery-ec2";
     version = esVersion;
