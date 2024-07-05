From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pkgs.*beat8: add elk8 packages
Date: Fri, 05 Jul 2024 11:14:36 +0000
Message-ID: <324787.patch.9d9ecdf24988@nixpkgs.nixlore.dev>
In-Reply-To: <324787@nixpkgs.nixlore.dev>
References: <324787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324787/commits/9d9ecdf2498847a1ceb09311b6123647ecb4ff7a
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/logging/beats/7.x.nix     | 60 ----------------------
 pkgs/misc/logging/beats/default.nix | 79 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  9 +++-
 3 files changed, 86 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/misc/logging/beats/7.x.nix
 create mode 100644 pkgs/misc/logging/beats/default.nix

diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
deleted file mode 100644
index 70c1e26a49d6..000000000000
--- a/pkgs/misc/logging/beats/7.x.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib, fetchFromGitHub, elk7Version, buildGoModule, libpcap, nixosTests, systemd, config }:
-
-let beat = package: extraArgs: buildGoModule (lib.attrsets.recursiveUpdate (rec {
-  pname = package;
-  version = elk7Version;
-
-  src = fetchFromGitHub {
-    owner = "elastic";
-    repo = "beats";
-    rev = "v${version}";
-    hash = "sha256-0qwWHRIDLlnaPOCRmiiFGg+/jdanWuQtggM2QSaMR1o=";
-  };
-
-  vendorHash = "sha256-rwCCpptppkpvwQWUtqTjBUumP8GSpPHBTCaj0nYVQv8=";
-
-  subPackages = [ package ];
-
-  meta = with lib; {
-    homepage = "https://www.elastic.co/products/beats";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fadenb basvandijk dfithian ];
-    platforms = platforms.linux;
-  };
-}) extraArgs);
-in
-rec {
-  auditbeat7 = beat "auditbeat" { meta.description = "Lightweight shipper for audit data"; };
-  filebeat7 = beat "filebeat" {
-    meta.description = "Lightweight shipper for logfiles";
-    buildInputs = [ systemd ];
-    tags = [ "withjournald" ];
-    postFixup = ''
-      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemd) ]} "$out/bin/filebeat"
-    '';
-  };
-  heartbeat7 = beat "heartbeat" { meta.description = "Lightweight shipper for uptime monitoring"; };
-  metricbeat7 = beat "metricbeat" {
-    meta.description = "Lightweight shipper for metrics";
-    passthru.tests =
-      lib.optionalAttrs config.allowUnfree (
-        assert metricbeat7.drvPath == nixosTests.elk.unfree.ELK-7.elkPackages.metricbeat.drvPath;
-        {
-          elk = nixosTests.elk.unfree.ELK-7;
-        }
-      );
-  };
-  packetbeat7 = beat "packetbeat" {
-    buildInputs = [ libpcap ];
-    meta.description = "Network packet analyzer that ships data to Elasticsearch";
-    meta.longDescription = ''
-      Packetbeat is an open source network packet analyzer that ships the
-      data to Elasticsearch.
-
-      Think of it like a distributed real-time Wireshark with a lot more
-      analytics features. The Packetbeat shippers sniff the traffic between
-      your application processes, parse on the fly protocols like HTTP, MySQL,
-      PostgreSQL, Redis or Thrift and correlate the messages into transactions.
-    '';
-  };
-}
diff --git a/pkgs/misc/logging/beats/default.nix b/pkgs/misc/logging/beats/default.nix
new file mode 100644
index 000000000000..6445dfb685c7
--- /dev/null
+++ b/pkgs/misc/logging/beats/default.nix
@@ -0,0 +1,79 @@
+{ lib, fetchFromGitHub, elk7Version, elk8Version, buildGoModule, libpcap, nixosTests, systemd, config }:
+
+let beat = package: extraArgs: elkVersion: buildGoModule (lib.attrsets.recursiveUpdate (rec {
+  pname = package;
+  version = elkVersion;
+
+  src = fetchFromGitHub {
+    owner = "elastic";
+    repo = "beats";
+    rev = "v${version}";
+    hash = "sha256-0qwWHRIDLlnaPOCRmiiFGg+/jdanWuQtggM2QSaMR1o=";
+  };
+
+  vendorHash = "sha256-rwCCpptppkpvwQWUtqTjBUumP8GSpPHBTCaj0nYVQv8=";
+
+  subPackages = [ package ];
+
+  meta = with lib; {
+    homepage = "https://www.elastic.co/products/beats";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fadenb basvandijk dfithian ];
+    platforms = platforms.linux;
+  };
+}) extraArgs);
+
+  auditbeat = beat "auditbeat" { meta.description = "Lightweight shipper for audit data"; };
+  filebeat = beat "filebeat" {
+    meta.description = "Lightweight shipper for logfiles";
+    buildInputs = [ systemd ];
+    tags = [ "withjournald" ];
+    postFixup = ''
+      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemd) ]} "$out/bin/filebeat"
+    '';
+  };
+  heartbeat = beat "heartbeat" { meta.description = "Lightweight shipper for uptime monitoring"; };
+  packetbeat = beat "packetbeat" {
+    buildInputs = [ libpcap ];
+    meta.description = "Network packet analyzer that ships data to Elasticsearch";
+    meta.longDescription = ''
+      Packetbeat is an open source network packet analyzer that ships the
+      data to Elasticsearch.
+
+      Think of it like a distributed real-time Wireshark with a lot more
+      analytics features. The Packetbeat shippers sniff the traffic between
+      your application processes, parse on the fly protocols like HTTP, MySQL,
+      PostgreSQL, Redis or Thrift and correlate the messages into transactions.
+    '';
+  };
+in rec {
+  auditbeat7 = auditbeat elk7Version;
+  filebeat7 = filebeat elk7Version;
+  heartbeat7 = heartbeat elk7Version;
+  metricbeat7 = beat "metricbeat" {
+    meta.description = "Lightweight shipper for metrics";
+    passthru.tests =
+      lib.optionalAttrs config.allowUnfree (
+        assert metricbeat7.drvPath == nixosTests.elk.unfree.ELK-7.elkPackages.metricbeat.drvPath;
+        {
+          elk = nixosTests.elk.unfree.ELK-7;
+        }
+      );
+  } elk7Version;
+  packetbeat7 = packetbeat elk7Version;
+
+  auditbeat8 = auditbeat elk8Version;
+  filebeat8 = filebeat elk8Version;
+  heartbeat8 = heartbeat elk8Version;
+  metricbeat8 = beat "metricbeat" {
+    meta.description = "Lightweight shipper for metrics";
+    passthru.tests =
+      lib.optionalAttrs config.allowUnfree (
+        assert metricbeat8.drvPath == nixosTests.elk.unfree.ELK-8.elkPackages.metricbeat.drvPath;
+        {
+          elk = nixosTests.elk.unfree.ELK-8;
+        }
+      );
+  } elk8Version;
+  packetbeat8 = packetbeat elk8Version;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2adeb2266662..cd7459ef34fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4191,12 +4191,17 @@ with pkgs;
 
   bchunk = callPackage ../tools/cd-dvd/bchunk { };
 
-  inherit (callPackages ../misc/logging/beats/7.x.nix { })
+  inherit (callPackages ../misc/logging/beats { })
     auditbeat7
+    auditbeat8
     filebeat7
+    filebeat8
     heartbeat7
+    heartbeat8
     metricbeat7
-    packetbeat7;
+    metricbeat8
+    packetbeat7
+    packetbeat8;
 
   auditbeat = auditbeat7;
   filebeat = filebeat7;
