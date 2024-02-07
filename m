From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] apacheKafka: init 3.7.0. make default
Date: Wed, 07 Feb 2024 18:01:28 +0000
Message-ID: <287036.patch.4e5d90435044@nixpkgs.nixlore.dev>
In-Reply-To: <287036@nixpkgs.nixlore.dev>
References: <287036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287036/commits/4e5d90435044118493fa59c4f3b82222ebbf1a76
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kafka.nix                 | 1 +
 pkgs/servers/apache-kafka/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix       | 5 +++--
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/kafka.nix b/nixos/tests/kafka.nix
index 763143a965d6..37947ab5c504 100644
--- a/nixos/tests/kafka.nix
+++ b/nixos/tests/kafka.nix
@@ -105,6 +105,7 @@ let
 in with pkgs; {
   kafka_3_5 = makeKafkaTest "kafka_3_5" { kafkaPackage = apacheKafka_3_5; };
   kafka_3_6 = makeKafkaTest "kafka_3_6" { kafkaPackage = apacheKafka_3_6; };
+  kafka_3_7 = makeKafkaTest "kafka_3_7" { kafkaPackage = apacheKafka_3_7; };
   kafka = makeKafkaTest "kafka" { kafkaPackage = apacheKafka; };
   kafka_kraft = makeKafkaTest "kafka_kraft" { kafkaPackage = apacheKafka; mode = "kraft"; };
 }
diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index d575136f2a96..6cf4c6816eff 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -2,6 +2,12 @@
 
 let
   versionMap = {
+    "3_7" = {
+      kafkaVersion = "3.7.0";
+      scalaVersion = "2.13";
+      sha256 = "sha256-ZfJuWTe7t23+eN+0FnMN+n4zeLJ+E/0eIE8aEJm/r5w=";
+      jre = jdk17_headless;
+    };
     "3_6" = {
       kafkaVersion = "3.6.1";
       scalaVersion = "2.13";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57a38cd2bdd5..2b3f976f9df5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17957,9 +17957,10 @@ with pkgs;
 
   inherit (callPackages ../servers/apache-kafka { })
     apacheKafka_3_5
-    apacheKafka_3_6;
+    apacheKafka_3_6
+    apacheKafka_3_7;
 
-  apacheKafka = apacheKafka_3_6;
+  apacheKafka = apacheKafka_3_7;
 
   apng2gif = callPackage ../tools/graphics/apng2gif { };
 
