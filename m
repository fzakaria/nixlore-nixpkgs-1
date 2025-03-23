From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apacheKafka: init at 4.0.0
Date: Sun, 23 Mar 2025 17:09:09 +0000
Message-ID: <392450.patch.9d2159ebe053@nixpkgs.nixlore.dev>
In-Reply-To: <392450@nixpkgs.nixlore.dev>
References: <392450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392450/commits/9d2159ebe0531cb5f6cb5e21545f8f372ee4b3a1
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kafka.nix                 | 3 ++-
 pkgs/servers/apache-kafka/default.nix | 9 ++++++++-
 pkgs/top-level/all-packages.nix       | 5 +++--
 3 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/kafka.nix b/nixos/tests/kafka.nix
index 416c0dcb8081..5a1a8c5f8d1a 100644
--- a/nixos/tests/kafka.nix
+++ b/nixos/tests/kafka.nix
@@ -92,7 +92,7 @@ let
       kafka.succeed(
           "echo 'test 1' | "
           + "${kafkaPackage}/bin/kafka-console-producer.sh "
-          + "--broker-list localhost:9092 --topic testtopic"
+          + "--bootstrap-server localhost:9092 --topic testtopic"
       )
       assert "test 1" in kafka.succeed(
           "${kafkaPackage}/bin/kafka-console-consumer.sh "
@@ -106,6 +106,7 @@ in with pkgs; {
   kafka_3_7 = makeKafkaTest "kafka_3_7" { kafkaPackage = apacheKafka_3_7; };
   kafka_3_8 = makeKafkaTest "kafka_3_8" { kafkaPackage = apacheKafka_3_8; };
   kafka_3_9 = makeKafkaTest "kafka_3_9" { kafkaPackage = apacheKafka_3_9; };
+  kafka_4_0 = makeKafkaTest "kafka_4_0" { kafkaPackage = apacheKafka_4_0; mode = "kraft"; };
   kafka = makeKafkaTest "kafka" { kafkaPackage = apacheKafka; };
   kafka_kraft = makeKafkaTest "kafka_kraft" { kafkaPackage = apacheKafka; mode = "kraft"; };
 }
diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index 6e31ee06ca0e..59b09c319d38 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -1,7 +1,14 @@
-{ lib, stdenv, fetchurl, jdk17_headless, jdk11_headless, makeWrapper, bash, coreutils, gnugrep, gnused, ps, nixosTests }:
+{ lib, stdenv, fetchurl, jdk17_headless, makeWrapper, bash, coreutils, gnugrep, gnused, ps, nixosTests }:
 
 let
   versionMap = {
+    "4_0" = {
+      kafkaVersion = "4.0.0";
+      scalaVersion = "2.13";
+      sha256 = "sha256-e4Uuk4vAneEM2W7KN1UljH0l+4nb3XYwVxdgfhg14qo=";
+      jre = jdk17_headless;
+      nixosTest = nixosTests.kafka.kafka_4_0;
+    };
     "3_9" = {
       kafkaVersion = "3.9.0";
       scalaVersion = "2.13";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d00dbd901aa..84716cb276bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7410,9 +7410,10 @@ with pkgs;
   inherit (callPackages ../servers/apache-kafka { })
     apacheKafka_3_7
     apacheKafka_3_8
-    apacheKafka_3_9;
+    apacheKafka_3_9
+    apacheKafka_4_0;
 
-  apacheKafka = apacheKafka_3_8;
+  apacheKafka = apacheKafka_4_0;
 
   asn2quickder = python3Packages.callPackage ../development/tools/asn2quickder { };
 
