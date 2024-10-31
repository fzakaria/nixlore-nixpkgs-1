From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prometheus-surfboard-exporter: fix module vendoring
Date: Thu, 31 Oct 2024 13:11:36 +0000
Message-ID: <352602.patch.1b6b60047084@nixpkgs.nixlore.dev>
In-Reply-To: <352602@nixpkgs.nixlore.dev>
References: <352602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352602/commits/1b6b600470842ea582814b468a17d622ed7dadd4
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go 1.22 used the vendor directory without a valid modules.txt, but Go
1.23 this is no longer allowed.
---
 .../prometheus/surfboard-exporter.nix         | 30 --------
 .../surfboard-exporter/add-go-mod.patch       | 72 +++++++++++++++++++
 .../prometheus/surfboard-exporter/default.nix | 30 ++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 103 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/prometheus/surfboard-exporter.nix
 create mode 100644 pkgs/servers/monitoring/prometheus/surfboard-exporter/add-go-mod.patch
 create mode 100644 pkgs/servers/monitoring/prometheus/surfboard-exporter/default.nix

diff --git a/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix b/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix
deleted file mode 100644
index 1f215b4ffdc6..000000000000
--- a/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
-
-buildGoModule rec {
-  pname = "surfboard_exporter";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    rev = version;
-    owner = "ipstatic";
-    repo = "surfboard_exporter";
-    sha256 = "11qms26648nwlwslnaflinxcr5rnp55s908rm1qpnbz0jnxf5ipw";
-  };
-
-  postPatch = ''
-    go mod init github.com/ipstatic/surfboard_exporter
-  '';
-
-  vendorHash = null;
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) surfboard; };
-
-  meta = with lib; {
-    description = "Arris Surfboard signal metrics exporter";
-    mainProgram = "surfboard_exporter";
-    homepage = "https://github.com/ipstatic/surfboard_exporter";
-    license = licenses.mit;
-    maintainers = with maintainers; [ disassembler ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/monitoring/prometheus/surfboard-exporter/add-go-mod.patch b/pkgs/servers/monitoring/prometheus/surfboard-exporter/add-go-mod.patch
new file mode 100644
index 000000000000..6cf3cc4e3290
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/surfboard-exporter/add-go-mod.patch
@@ -0,0 +1,72 @@
+diff --git a/go.mod b/go.mod
+new file mode 100644
+index 0000000..64972bc
+--- /dev/null
++++ b/go.mod
+@@ -0,0 +1,20 @@
++module github.com/ipstatic/surfboard_exporter
++
++go 1.22
++
++require (
++	github.com/prometheus/client_golang v0.8.1-0.20160916180340-5636dc67ae77
++	github.com/prometheus/common v0.0.0-20160928123818-e35a2e33a50a
++	golang.org/x/net v0.0.0-20161019184016-3bafa3320efd
++)
++
++require (
++	github.com/Sirupsen/logrus v0.10.1-0.20160829202321-3ec0642a7fb6 // indirect
++	github.com/beorn7/perks v0.0.0-20160804104726-4c0e84591b9a // indirect
++	github.com/golang/protobuf v0.0.0-20160926185624-87c000235d3d // indirect
++	github.com/matttproud/golang_protobuf_extensions v1.0.1 // indirect
++	github.com/prometheus/client_model v0.0.0-20150212101744-fa8ad6fec335 // indirect
++	github.com/prometheus/procfs v0.0.0-20160411190841-abf152e5f3e9 // indirect
++	github.com/stretchr/testify v1.9.0 // indirect
++	golang.org/x/sys v0.26.0 // indirect
++)
+diff --git a/vendor/modules.txt b/vendor/modules.txt
+new file mode 100644
+index 0000000..d7c6fa3
+--- /dev/null
++++ b/vendor/modules.txt
+@@ -0,0 +1,40 @@
++# github.com/Sirupsen/logrus v0.10.1-0.20160829202321-3ec0642a7fb6
++## explicit
++github.com/Sirupsen/logrus
++# github.com/beorn7/perks v0.0.0-20160804104726-4c0e84591b9a
++## explicit
++github.com/beorn7/perks/quantile
++# github.com/golang/protobuf v0.0.0-20160926185624-87c000235d3d
++## explicit
++github.com/golang/protobuf/proto
++# github.com/matttproud/golang_protobuf_extensions v1.0.1
++## explicit
++github.com/matttproud/golang_protobuf_extensions/pbutil
++# github.com/prometheus/client_golang v0.8.1-0.20160916180340-5636dc67ae77
++## explicit
++github.com/prometheus/client_golang/prometheus
++# github.com/prometheus/client_model v0.0.0-20150212101744-fa8ad6fec335
++## explicit
++github.com/prometheus/client_model/go
++# github.com/prometheus/common v0.0.0-20160928123818-e35a2e33a50a
++## explicit
++github.com/prometheus/common/expfmt
++github.com/prometheus/common/internal/bitbucket.org/ww/goautoneg
++github.com/prometheus/common/log
++github.com/prometheus/common/model
++github.com/prometheus/common/version
++# github.com/prometheus/procfs v0.0.0-20160411190841-abf152e5f3e9
++## explicit
++github.com/prometheus/procfs
++# github.com/stretchr/testify v1.9.0
++## explicit; go 1.17
++# golang.org/x/net v0.0.0-20161019184016-3bafa3320efd
++## explicit
++golang.org/x/net/html
++golang.org/x/net/html/atom
++# golang.org/x/sys v0.26.0
++## explicit; go 1.18
++golang.org/x/sys/unix
++golang.org/x/sys/windows
++golang.org/x/sys/windows/registry
++golang.org/x/sys/windows/svc/eventlog
diff --git a/pkgs/servers/monitoring/prometheus/surfboard-exporter/default.nix b/pkgs/servers/monitoring/prometheus/surfboard-exporter/default.nix
new file mode 100644
index 000000000000..780d090f41cf
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/surfboard-exporter/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+
+buildGoModule rec {
+  pname = "surfboard_exporter";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    rev = version;
+    owner = "ipstatic";
+    repo = "surfboard_exporter";
+    sha256 = "11qms26648nwlwslnaflinxcr5rnp55s908rm1qpnbz0jnxf5ipw";
+  };
+
+  patches = [
+    ./add-go-mod.patch
+  ];
+
+  vendorHash = null;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) surfboard; };
+
+  meta = with lib; {
+    description = "Arris Surfboard signal metrics exporter";
+    mainProgram = "surfboard_exporter";
+    homepage = "https://github.com/ipstatic/surfboard_exporter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ disassembler ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1e1a1c83cc4..4b952e770c4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24919,7 +24919,7 @@ with pkgs;
   prometheus-smokeping-prober = callPackage ../servers/monitoring/prometheus/smokeping-prober.nix { };
   prometheus-snmp-exporter = callPackage ../servers/monitoring/prometheus/snmp-exporter.nix { };
   prometheus-statsd-exporter = callPackage ../servers/monitoring/prometheus/statsd-exporter.nix { };
-  prometheus-surfboard-exporter = callPackage ../servers/monitoring/prometheus/surfboard-exporter.nix { };
+  prometheus-surfboard-exporter = callPackage ../servers/monitoring/prometheus/surfboard-exporter { };
   prometheus-sql-exporter = callPackage ../servers/monitoring/prometheus/sql-exporter.nix { };
   prometheus-systemd-exporter = callPackage ../servers/monitoring/prometheus/systemd-exporter.nix { };
   prometheus-unbound-exporter = callPackage ../servers/monitoring/prometheus/unbound-exporter.nix { };
