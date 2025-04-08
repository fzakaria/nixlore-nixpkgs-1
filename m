From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheKafka.tests: fix the eval
Date: Tue, 08 Apr 2025 05:27:19 +0000
Message-ID: <397002.patch.ce4b0e657ec5@nixpkgs.nixlore.dev>
In-Reply-To: <397002@nixpkgs.nixlore.dev>
References: <397002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397002/commits/ce4b0e657ec589f8fdb42c5e7219da8cd31197be
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. apacheKafka.tests
    error:
       … while evaluating the attribute 'nixos'
         at pkgs/servers/apache-kafka/default.nix:94:9:
           93|         inherit (versionInfo) jre; # Used by the NixOS module to select the supported JRE
           94|         tests.nixos = versionInfo.nixosTest;
             |         ^
           95|       };

       … while evaluating the attribute 'nixosTest'
         at pkgs/servers/apache-kafka/default.nix:22:7:
           21|       jre = jdk17_headless;
           22|       nixosTest = nixosTests.kafka.kafka_4_0;
             |       ^
           23|     };

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'kafka_4_0' missing
       at pkgs/servers/apache-kafka/default.nix:22:19:
           21|       jre = jdk17_headless;
           22|       nixosTest = nixosTests.kafka.kafka_4_0;
             |                   ^
           23|     };
---
 pkgs/servers/apache-kafka/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index a6d3d72c9f3f..71e3e6c97e1e 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -19,28 +19,28 @@ let
       scalaVersion = "2.13";
       sha256 = "sha256-e4Uuk4vAneEM2W7KN1UljH0l+4nb3XYwVxdgfhg14qo=";
       jre = jdk17_headless;
-      nixosTest = nixosTests.kafka.kafka_4_0;
+      nixosTest = nixosTests.kafka.base.kafka_4_0;
     };
     "3_9" = {
       kafkaVersion = "3.9.0";
       scalaVersion = "2.13";
       sha256 = "sha256-q8REAt3xA+OPGbDktE5l2pqDG6nlj9dyUEGxqhaO6NE=";
       jre = jdk17_headless;
-      nixosTest = nixosTests.kafka.kafka_3_9;
+      nixosTest = nixosTests.kafka.base.kafka_3_9;
     };
     "3_8" = {
       kafkaVersion = "3.8.1";
       scalaVersion = "2.13";
       sha256 = "sha256-IhdChtYMqmKyVQbEhpRLxuBNjLLS8VCD0v60gjl3i2I=";
       jre = jdk17_headless;
-      nixosTest = nixosTests.kafka.kafka_3_8;
+      nixosTest = nixosTests.kafka.base.kafka_3_8;
     };
     "3_7" = {
       kafkaVersion = "3.7.1";
       scalaVersion = "2.13";
       sha256 = "sha256-YqyuShQ92YPcfrSATVdEugxQsZm1CPWZ7wAQIOJVj8k=";
       jre = jdk17_headless;
-      nixosTest = nixosTests.kafka.kafka_3_7;
+      nixosTest = nixosTests.kafka.base.kafka_3_7;
     };
   };
 
