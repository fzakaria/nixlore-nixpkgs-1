From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus: Migrated to by-name
Date: Sat, 26 Oct 2024 09:01:20 +0000
Message-ID: <351388.patch.286946706373@nixpkgs.nixlore.dev>
In-Reply-To: <351388@nixpkgs.nixlore.dev>
References: <351388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351388/commits/286946706373c06972c31cc5eebee7e606077750
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix        | 134 ++++++++++++++++++
 .../servers/monitoring/prometheus/default.nix | 134 ------------------
 pkgs/top-level/all-packages.nix               |   1 -
 3 files changed, 134 insertions(+), 135 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/default.nix

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
new file mode 100644
index 000000000000..d3145ad7075d
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -0,0 +1,134 @@
+{ stdenv
+, lib
+, go
+, buildGoModule
+, fetchFromGitHub
+, fetchurl
+, nixosTests
+, enableAWS ? true
+, enableAzure ? true
+, enableConsul ? true
+, enableDigitalOcean ? true
+, enableDNS ? true
+, enableEureka ? true
+, enableGCE ? true
+, enableHetzner ? true
+, enableIONOS ? true
+, enableKubernetes ? true
+, enableLinode ? true
+, enableMarathon ? true
+, enableMoby ? true
+, enableNomad ? true
+, enableOpenstack ? true
+, enableOVHCloud ? true
+, enablePuppetDB ? true
+, enableScaleway ? true
+, enableTriton ? true
+, enableUyuni ? true
+, enableVultr ? true
+, enableXDS ? true
+, enableZookeeper ? true
+}:
+
+let
+  version = "2.55.0";
+  webUiStatic = fetchurl {
+    url = "https://github.com/prometheus/prometheus/releases/download/v${version}/prometheus-web-ui-${version}.tar.gz";
+    hash = "sha256-iSiK6JKm78AMANfBydfCQu+aUpw6B1sZ5fGPa0KL7Fs=";
+  };
+in
+buildGoModule rec {
+  pname = "prometheus";
+  inherit version;
+
+  outputs = [ "out" "doc" "cli" ];
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "prometheus";
+    rev = "v${version}";
+    hash = "sha256-yzAp/YxLCWlpkj5z2aUdsokDaFvRwVnT6ViwL3hivdI=";
+  };
+
+  vendorHash = "sha256-p2PjhFT8KOido+MMmKc7eHPkE175my3VfTp1G8bBZcA=";
+
+  excludedPackages = [ "documentation/prometheus-mixin" ];
+
+  postPatch = ''
+    tar -C web/ui -xzf ${webUiStatic}
+
+    patchShebangs scripts
+
+    # Enable only select service discovery to shrink binaries.
+    (
+      true # prevent bash syntax error when all plugins are disabled
+    ${lib.optionalString enableAWS          "echo - github.com/prometheus/prometheus/discovery/aws"}
+    ${lib.optionalString enableAzure        "echo - github.com/prometheus/prometheus/discovery/azure"}
+    ${lib.optionalString enableConsul       "echo - github.com/prometheus/prometheus/discovery/consul"}
+    ${lib.optionalString enableDigitalOcean "echo - github.com/prometheus/prometheus/discovery/digitalocean"}
+    ${lib.optionalString enableDNS          "echo - github.com/prometheus/prometheus/discovery/dns"}
+    ${lib.optionalString enableEureka       "echo - github.com/prometheus/prometheus/discovery/eureka"}
+    ${lib.optionalString enableGCE          "echo - github.com/prometheus/prometheus/discovery/gce"}
+    ${lib.optionalString enableHetzner      "echo - github.com/prometheus/prometheus/discovery/hetzner"}
+    ${lib.optionalString enableIONOS        "echo - github.com/prometheus/prometheus/discovery/ionos"}
+    ${lib.optionalString enableKubernetes   "echo - github.com/prometheus/prometheus/discovery/kubernetes"}
+    ${lib.optionalString enableLinode       "echo - github.com/prometheus/prometheus/discovery/linode"}
+    ${lib.optionalString enableMarathon     "echo - github.com/prometheus/prometheus/discovery/marathon"}
+    ${lib.optionalString enableMoby         "echo - github.com/prometheus/prometheus/discovery/moby"}
+    ${lib.optionalString enableNomad        "echo - github.com/prometheus/prometheus/discovery/nomad"}
+    ${lib.optionalString enableOpenstack    "echo - github.com/prometheus/prometheus/discovery/openstack"}
+    ${lib.optionalString enableOVHCloud     "echo - github.com/prometheus/prometheus/discovery/ovhcloud"}
+    ${lib.optionalString enablePuppetDB     "echo - github.com/prometheus/prometheus/discovery/puppetdb"}
+    ${lib.optionalString enableScaleway     "echo - github.com/prometheus/prometheus/discovery/scaleway"}
+    ${lib.optionalString enableTriton       "echo - github.com/prometheus/prometheus/discovery/triton"}
+    ${lib.optionalString enableUyuni        "echo - github.com/prometheus/prometheus/discovery/uyuni"}
+    ${lib.optionalString enableVultr        "echo - github.com/prometheus/prometheus/discovery/vultr"}
+    ${lib.optionalString enableXDS          "echo - github.com/prometheus/prometheus/discovery/xds"}
+    ${lib.optionalString enableZookeeper    "echo - github.com/prometheus/prometheus/discovery/zookeeper"}
+    ) > plugins.yml
+  '';
+
+  preBuild = ''
+    if [[ -d vendor ]]; then GOARCH= make -o assets assets-compress plugins; fi
+  '';
+
+  tags = [ "builtinassets" ];
+
+  ldflags =
+    let
+      t = "github.com/prometheus/common/version";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${t}.Version=${version}"
+      "-X ${t}.Revision=unknown"
+      "-X ${t}.Branch=unknown"
+      "-X ${t}.BuildUser=nix@nixpkgs"
+      "-X ${t}.BuildDate=unknown"
+      "-X ${t}.GoVersion=${lib.getVersion go}"
+    ];
+
+  preInstall = ''
+    mkdir -p "$out/share/doc/prometheus" "$out/etc/prometheus"
+    cp -a $src/documentation/* $out/share/doc/prometheus
+    cp -a $src/console_libraries $src/consoles $out/etc/prometheus
+  '';
+
+  postInstall = ''
+    moveToOutput bin/promtool $cli
+  '';
+
+  # https://hydra.nixos.org/build/130673870/nixlog/1
+  # Test mock data uses 64 bit data without an explicit (u)int64
+  doCheck = !(stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.parsed.cpu.bits < 64);
+
+  passthru.tests = { inherit (nixosTests) prometheus; };
+
+  meta = with lib; {
+    description = "Service monitoring system and time series database";
+    homepage = "https://prometheus.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fpletz willibutz Frostman ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
deleted file mode 100644
index d3145ad7075d..000000000000
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{ stdenv
-, lib
-, go
-, buildGoModule
-, fetchFromGitHub
-, fetchurl
-, nixosTests
-, enableAWS ? true
-, enableAzure ? true
-, enableConsul ? true
-, enableDigitalOcean ? true
-, enableDNS ? true
-, enableEureka ? true
-, enableGCE ? true
-, enableHetzner ? true
-, enableIONOS ? true
-, enableKubernetes ? true
-, enableLinode ? true
-, enableMarathon ? true
-, enableMoby ? true
-, enableNomad ? true
-, enableOpenstack ? true
-, enableOVHCloud ? true
-, enablePuppetDB ? true
-, enableScaleway ? true
-, enableTriton ? true
-, enableUyuni ? true
-, enableVultr ? true
-, enableXDS ? true
-, enableZookeeper ? true
-}:
-
-let
-  version = "2.55.0";
-  webUiStatic = fetchurl {
-    url = "https://github.com/prometheus/prometheus/releases/download/v${version}/prometheus-web-ui-${version}.tar.gz";
-    hash = "sha256-iSiK6JKm78AMANfBydfCQu+aUpw6B1sZ5fGPa0KL7Fs=";
-  };
-in
-buildGoModule rec {
-  pname = "prometheus";
-  inherit version;
-
-  outputs = [ "out" "doc" "cli" ];
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "prometheus";
-    rev = "v${version}";
-    hash = "sha256-yzAp/YxLCWlpkj5z2aUdsokDaFvRwVnT6ViwL3hivdI=";
-  };
-
-  vendorHash = "sha256-p2PjhFT8KOido+MMmKc7eHPkE175my3VfTp1G8bBZcA=";
-
-  excludedPackages = [ "documentation/prometheus-mixin" ];
-
-  postPatch = ''
-    tar -C web/ui -xzf ${webUiStatic}
-
-    patchShebangs scripts
-
-    # Enable only select service discovery to shrink binaries.
-    (
-      true # prevent bash syntax error when all plugins are disabled
-    ${lib.optionalString enableAWS          "echo - github.com/prometheus/prometheus/discovery/aws"}
-    ${lib.optionalString enableAzure        "echo - github.com/prometheus/prometheus/discovery/azure"}
-    ${lib.optionalString enableConsul       "echo - github.com/prometheus/prometheus/discovery/consul"}
-    ${lib.optionalString enableDigitalOcean "echo - github.com/prometheus/prometheus/discovery/digitalocean"}
-    ${lib.optionalString enableDNS          "echo - github.com/prometheus/prometheus/discovery/dns"}
-    ${lib.optionalString enableEureka       "echo - github.com/prometheus/prometheus/discovery/eureka"}
-    ${lib.optionalString enableGCE          "echo - github.com/prometheus/prometheus/discovery/gce"}
-    ${lib.optionalString enableHetzner      "echo - github.com/prometheus/prometheus/discovery/hetzner"}
-    ${lib.optionalString enableIONOS        "echo - github.com/prometheus/prometheus/discovery/ionos"}
-    ${lib.optionalString enableKubernetes   "echo - github.com/prometheus/prometheus/discovery/kubernetes"}
-    ${lib.optionalString enableLinode       "echo - github.com/prometheus/prometheus/discovery/linode"}
-    ${lib.optionalString enableMarathon     "echo - github.com/prometheus/prometheus/discovery/marathon"}
-    ${lib.optionalString enableMoby         "echo - github.com/prometheus/prometheus/discovery/moby"}
-    ${lib.optionalString enableNomad        "echo - github.com/prometheus/prometheus/discovery/nomad"}
-    ${lib.optionalString enableOpenstack    "echo - github.com/prometheus/prometheus/discovery/openstack"}
-    ${lib.optionalString enableOVHCloud     "echo - github.com/prometheus/prometheus/discovery/ovhcloud"}
-    ${lib.optionalString enablePuppetDB     "echo - github.com/prometheus/prometheus/discovery/puppetdb"}
-    ${lib.optionalString enableScaleway     "echo - github.com/prometheus/prometheus/discovery/scaleway"}
-    ${lib.optionalString enableTriton       "echo - github.com/prometheus/prometheus/discovery/triton"}
-    ${lib.optionalString enableUyuni        "echo - github.com/prometheus/prometheus/discovery/uyuni"}
-    ${lib.optionalString enableVultr        "echo - github.com/prometheus/prometheus/discovery/vultr"}
-    ${lib.optionalString enableXDS          "echo - github.com/prometheus/prometheus/discovery/xds"}
-    ${lib.optionalString enableZookeeper    "echo - github.com/prometheus/prometheus/discovery/zookeeper"}
-    ) > plugins.yml
-  '';
-
-  preBuild = ''
-    if [[ -d vendor ]]; then GOARCH= make -o assets assets-compress plugins; fi
-  '';
-
-  tags = [ "builtinassets" ];
-
-  ldflags =
-    let
-      t = "github.com/prometheus/common/version";
-    in
-    [
-      "-s"
-      "-w"
-      "-X ${t}.Version=${version}"
-      "-X ${t}.Revision=unknown"
-      "-X ${t}.Branch=unknown"
-      "-X ${t}.BuildUser=nix@nixpkgs"
-      "-X ${t}.BuildDate=unknown"
-      "-X ${t}.GoVersion=${lib.getVersion go}"
-    ];
-
-  preInstall = ''
-    mkdir -p "$out/share/doc/prometheus" "$out/etc/prometheus"
-    cp -a $src/documentation/* $out/share/doc/prometheus
-    cp -a $src/console_libraries $src/consoles $out/etc/prometheus
-  '';
-
-  postInstall = ''
-    moveToOutput bin/promtool $cli
-  '';
-
-  # https://hydra.nixos.org/build/130673870/nixlog/1
-  # Test mock data uses 64 bit data without an explicit (u)int64
-  doCheck = !(stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.parsed.cpu.bits < 64);
-
-  passthru.tests = { inherit (nixosTests) prometheus; };
-
-  meta = with lib; {
-    description = "Service monitoring system and time series database";
-    homepage = "https://prometheus.io";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fpletz willibutz Frostman ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b71bc9b6453..55ff854e8120 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24902,7 +24902,6 @@ with pkgs;
   liquibase_redshift_extension = callPackage ../development/java-modules/liquibase_redshift_extension { };
 
   prom2json = callPackage ../servers/monitoring/prometheus/prom2json.nix { };
-  prometheus = callPackage ../servers/monitoring/prometheus { };
   prometheus-alertmanager = callPackage ../servers/monitoring/prometheus/alertmanager.nix { };
   prometheus-apcupsd-exporter = callPackage ../servers/monitoring/prometheus/apcupsd-exporter.nix { };
   prometheus-artifactory-exporter = callPackage ../servers/monitoring/prometheus/artifactory-exporter.nix { };
