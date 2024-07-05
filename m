From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixosTests.elk.unfree.ELK-8: add elasticsearch8 testcases and adoption to re use tests from elasticsearch7
Date: Fri, 05 Jul 2024 11:14:39 +0000
Message-ID: <324787.patch.f8a30bc95940@nixpkgs.nixlore.dev>
In-Reply-To: <324787@nixpkgs.nixlore.dev>
References: <324787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324787/commits/f8a30bc95940e1ca496b17655bd27be3fbc25cfa
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/elk.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index 87c82877fe10..042b57299ef5 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -117,6 +117,11 @@ let
               elasticsearch = {
                 enable = true;
                 package = elk.elasticsearch;
+                # starting with elastic8, security is enabled by default;
+                # thus we need to deactivate it.
+                extraConf = lib.optionalString (builtins.compareVersions elk.elasticsearch.version "8" >= 0) ''
+                  xpack.security.enabled: false
+                '';
               };
 
               elasticsearch-curator = {
@@ -272,5 +277,11 @@ in {
       filebeat      = pkgs.filebeat7;
       metricbeat    = pkgs.metricbeat7;
     };
+    ELK-8 = mkElkTest "elk-8" {
+      elasticsearch = pkgs.elasticsearch8;
+      logstash = pkgs.logstash8;
+      filebeat = pkgs.filebeat8;
+      metricbeat = pkgs.metricbeat8;
+    };
   };
 }
