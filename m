From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omada-software-controller: init at 6.3.0.45
Date: Tue, 01 Oct 2024 06:20:56 +0000
Message-ID: <345652.patch.fd8063113788@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652/commits/fd8063113788123844d98a59219b815b350d80ac
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/omada.nix   | 140 ++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/omada.nix                         |  33 ++++
 .../control-script.patch                      |  46 ++++++
 .../om/omada-software-controller/package.nix  | 149 ++++++++++++++++++
 7 files changed, 372 insertions(+)
 create mode 100644 nixos/modules/services/networking/omada.nix
 create mode 100644 nixos/tests/omada.nix
 create mode 100644 pkgs/by-name/om/omada-software-controller/control-script.patch
 create mode 100644 pkgs/by-name/om/omada-software-controller/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 8bea08ecd164..2a063c5b4a9c 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -161,6 +161,8 @@ Alongside many enhancements to NixOS modules and general system improvements, th
 
 - [immich-public-proxy](https://github.com/alangrainger/immich-public-proxy), a proxy for sharing Immich albums without exposing the Immich API. Available as [services.immich-public-proxy](#opt-services.immich-public-proxy.enable).
 
+- [Omada Software Controller](https://www.tp-link.com/us/business-networking/omada-sdn-controller/omada-software-controller), a professional and free on-premises controller for the Omada Software Defined Networking (SDN) platform, provides centralized management of Omada access points, switches and routers. Available as [services.omada](#opt-services.omada.enable).
+
 - [Zipline](https://zipline.diced.sh/), a ShareX/file upload server that is easy to use, packed with features, and with an easy setup. Available as [services.zipline](#opt-services.zipline.enable).
 
 - [GlitchTip](https://glitchtip.com/), an open source Sentry API compatible error tracking platform. Available as [services.glitchtip](#opt-services.glitchtip.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a7a07eff0c22..6ad9c9bef82f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1378,6 +1378,7 @@
   ./services/networking/ofono.nix
   ./services/networking/oidentd.nix
   ./services/networking/oink.nix
+  ./services/networking/omada.nix
   ./services/networking/onedrive.nix
   ./services/networking/openconnect.nix
   ./services/networking/openvpn.nix
diff --git a/nixos/modules/services/networking/omada.nix b/nixos/modules/services/networking/omada.nix
new file mode 100644
index 000000000000..1be5da82f465
--- /dev/null
+++ b/nixos/modules/services/networking/omada.nix
@@ -0,0 +1,140 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.omada;
+in
+
+{
+  options = {
+    services.omada = {
+      enable = lib.mkEnableOption "Enable the Omada Software Controller service.";
+
+      package = lib.mkPackageOption pkgs "omada-software-controller" { };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "omada";
+        description = ''
+          User under which the Omada Software Controller service runs.
+        '';
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "omada";
+        description = ''
+          Group under which the Omada Software Controller service runs.
+        '';
+      };
+
+      dataDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/omada";
+        description = ''
+          The path where the Omada Software Controller stores all data. This path must
+          be in sync with the omada-software-controller package (where it is hardcoded
+          during the build in accordance with its own `dataDir` argument).
+        '';
+      };
+
+      openFirewallDevicePorts = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to open the firewall ports required for Omada devices to communicate
+          with the Omada Software Controller (discovery, adoption, management, etc.).
+        '';
+      };
+
+      openFirewallWebPorts = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to open the firewall ports of the web interface (8043, 8088).
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.groups.${cfg.group} = { };
+
+    users.users.${cfg.user} = {
+      description = "Omada Software Controller user";
+      group = cfg.group;
+      home = cfg.dataDir;
+      createHome = true;
+      isSystemUser = true;
+    };
+
+    systemd.tmpfiles.settings."10-omada" =
+      lib.genAttrs
+        (map (dir: "${cfg.dataDir}/${dir}") [
+          "data"
+          "logs"
+          "properties"
+          "work"
+        ])
+        (_: {
+          d = {
+            user = cfg.user;
+            group = cfg.group;
+          };
+        });
+
+    systemd.services.omada = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      description = "Omada Software Controller";
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} start";
+        ExecStop = "${lib.getExe cfg.package} stop";
+        # The control script asks for confirmation (y/n) before starting when
+        # it detects that MongoDB was upgraded across major versions. Answer it,
+        # otherwise its read loop would spin forever on an EOF stdin.
+        StandardInput = "data";
+        StandardInputText = "y";
+        Type = "forking";
+        TimeoutSec = 300;
+        RuntimeDirectory = "omada";
+        RuntimeDirectoryMode = "0755";
+        PIDFile = "/run/omada/omada.pid";
+        WorkingDirectory = cfg.dataDir;
+        StateDirectory = baseNameOf cfg.dataDir;
+        User = cfg.user;
+        Group = cfg.group;
+        Environment = [
+          "OMADA_USER=${cfg.user}"
+        ];
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = {
+      allowedUDPPorts = lib.optionals cfg.openFirewallDevicePorts [
+        19810 # discovery port
+        29810 # discovery port
+      ];
+      allowedTCPPorts =
+        lib.optionals cfg.openFirewallDevicePorts [
+          29811 # management port
+          29812 # adoption port
+          29813 # upgrade port
+          29814 # management port
+          29815 # transfer port
+          29816 # rtty port
+          29817 # device management port
+        ]
+        ++ lib.optionals cfg.openFirewallWebPorts [
+          8043 # web port (HTTPS)
+          8088 # web port (HTTP)
+        ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d480c9263a77..71536054c664 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1296,6 +1296,7 @@ in
   ollama-cuda = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ollama-cuda.nix;
   ollama-rocm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ollama-rocm.nix;
   ollama-vulkan = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ollama-vulkan.nix;
+  omada = runTestOn [ "x86_64-linux" ] ./omada.nix;
   ombi = runTest ./ombi.nix;
   omnom = runTest ./omnom;
   oncall = runTest ./web-apps/oncall.nix;
diff --git a/nixos/tests/omada.nix b/nixos/tests/omada.nix
new file mode 100644
index 000000000000..6ab756782720
--- /dev/null
+++ b/nixos/tests/omada.nix
@@ -0,0 +1,33 @@
+{ lib, ... }:
+
+let
+  port = 8088;
+in
+
+{
+  name = "omada";
+  meta.maintainers = with lib.maintainers; [ pathob ];
+
+  nodes.machine = {
+    # The controller (Java) plus the MongoDB it launches need more than the
+    # default 1 GiB of memory.
+    virtualisation.memorySize = 2048;
+
+    services.omada = {
+      enable = true;
+    };
+  };
+
+  testScript = ''
+    def omada_is_up(_) -> bool:
+        status, _ = machine.execute("curl --fail http://localhost:${toString port}")
+        return status == 0
+
+    machine.start()
+    machine.wait_for_unit("omada.service")
+    machine.wait_for_open_port(${toString port})
+
+    with machine.nested("Waiting for UI to work"):
+        retry(omada_is_up)
+  '';
+}
diff --git a/pkgs/by-name/om/omada-software-controller/control-script.patch b/pkgs/by-name/om/omada-software-controller/control-script.patch
new file mode 100644
index 000000000000..a554e0e5745c
--- /dev/null
+++ b/pkgs/by-name/om/omada-software-controller/control-script.patch
@@ -0,0 +1,46 @@
+--- a/bin/control.sh
++++ b/bin/control.sh
+@@ -13,10 +13,9 @@
+ ### END INIT INFO
+
+-export XDG_CONFIG_HOME=/opt/tplink/EAPController/data/chromium
+-
+ NAME="omada"
+ DESC="Omada Network Application"
+
+ OMADA_HOME=$(dirname $(dirname $(readlink -f $0)))
++export XDG_CONFIG_HOME="${OMADA_HOME}/data/chromium"
+ LOG_DIR="${OMADA_HOME}/logs"
+ WORK_DIR="${OMADA_HOME}/work"
+@@ -32,5 +31,5 @@
+ STARTUP_INFO_PATH="${OMADA_HOME}/data/startupInfo"
+ # Define the file path to save the previous MongoDB version
+-LAST_VERSION_FILE="/opt/tplink/EAPController/data/check-mongo/LAST_MAIN_VERSION.info"
++LAST_VERSION_FILE="${OMADA_HOME}/data/check-mongo/LAST_MAIN_VERSION.info"
+ # Define a legal sequence for upgrading major versions (in order, without skipping levels)
+ VALID_VERSIONS=("3.0" "3.2" "3.4" "3.6" "4.0" "4.2" "4.4" "5.0" "6.0" "7.0" "8.0")
+@@ -39,5 +38,5 @@
+ OMADA_GROUP=$(id -gn ${OMADA_USER})
+
+-PID_FILE="/var/run/${NAME}.pid"
++PID_FILE="/run/omada/omada.pid"
+
+ help() {
+@@ -162,7 +161,4 @@
+ }
+
+-# root permission check
+-check_root_perms
+-
+ # JSVC - for running java apps as services
+ JSVC=$(command -v jsvc)
+@@ -251,4 +247,9 @@
+     fi
+
++    # copy default config files if they don't exist yet and make them user-writable
++    cp -rn ${OMADA_HOME}/defaults/data/* ${OMADA_HOME}/data
++    cp -rn ${OMADA_HOME}/defaults/properties/* ${OMADA_HOME}/properties
++    chmod -R +w ${OMADA_HOME}/{data,properties}
++
+     # Check if there are any cross version issues with MongoDB during startup compared to the previous startup
+     judge_mongo_version
diff --git a/pkgs/by-name/om/omada-software-controller/package.nix b/pkgs/by-name/om/omada-software-controller/package.nix
new file mode 100644
index 000000000000..05f31d09f568
--- /dev/null
+++ b/pkgs/by-name/om/omada-software-controller/package.nix
@@ -0,0 +1,149 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  writeScriptBin,
+  bash,
+  coreutils,
+  curl,
+  jsvc,
+  mongodb-ce,
+  jdk_headless,
+  procps,
+  which,
+  testers,
+  writeShellScript,
+  common-updater-scripts,
+  pup,
+  gnugrep,
+  gnused,
+  dataDir ? "/var/lib/omada",
+}:
+
+let
+  # Use the prebuilt MongoDB Community Edition to avoid building MongoDB from source.
+  mongodb = mongodb-ce;
+
+  # The 'arch' command is required during runtime with is equivalent to 'uname -m':
+  arch = writeScriptBin "arch" "${lib.getExe' coreutils "uname"} -m";
+
+  jsvcWithSameJdkVersion = jsvc.override {
+    jdk = jdk_headless;
+    jre = jdk_headless;
+  };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "omada-software-controller";
+  version = "6.3.0.45";
+
+  src = fetchurl {
+    url = "https://static.tp-link.com/upload/software/2026/202609/20260904/Omada_Network_Application_v6.3.0.45_linux_x64_20260903171900.tar.gz";
+    hash = "sha256-2t9+GH+ishiSo/Jkda4VNg9B1k9XinDwgB0q4Z2p62o=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    ./control-script.patch
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    bash
+  ];
+
+  runtimeDeps = [
+    arch
+    bash
+    coreutils
+    curl
+    jdk_headless
+    jsvcWithSameJdkVersion
+    procps
+    which
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/defaults
+    cp -r ./* $out
+    patchShebangs $out
+
+    # Move away the persistable data and property directories, storing them as defaults
+    mv $out/data $out/defaults/data
+    mv $out/properties $out/defaults/properties
+
+    # Remove other persistable directories and the interactive (un)install scripts
+    rm -rf $out/{logs,work}
+    rm -f $out/{install.sh,uninstall.sh}
+
+    # Create links for all persisteable directories to the dataDir
+    ln -s ${dataDir}/logs $out/logs
+    ln -s ${dataDir}/work $out/work
+    ln -s ${dataDir}/data $out/data
+    ln -s ${dataDir}/properties $out/properties
+
+    # Create link for mongod binary in expected location
+    ln -s ${mongodb}/bin/mongod $out/bin/mongod
+
+    # Create wrapped executables with different names
+    makeWrapper $out/bin/control.sh $out/bin/omada \
+      --prefix PATH : "${lib.makeBinPath finalAttrs.runtimeDeps}"
+    makeWrapper $out/bin/control.sh $out/bin/tpeap \
+      --prefix PATH : "${lib.makeBinPath finalAttrs.runtimeDeps}"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "omada version";
+      version = "v${finalAttrs.version}";
+    };
+
+    updateScript = writeShellScript "update-${finalAttrs.pname}" ''
+      set -o errexit
+      export PATH="${
+        lib.makeBinPath [
+          common-updater-scripts
+          curl
+          gnugrep
+          gnused
+          pup
+        ]
+      }:$PATH"
+      NEW_DOWNLOAD_URL=$(curl -s "https://www.tp-link.com/us/support/download/omada-software-controller/" \
+        | pup 'table.download-resource-table tbody tr:first-child th:nth-child(2) a attr{href}' \
+        | grep -P '.*Omada_.*_v[^_]*_linux_x64.*\.tar\.gz' \
+        | head -n 1)
+      NEW_VERSION=$(echo "$NEW_DOWNLOAD_URL" \
+        | sed -n 's/.*_v\([^_]*\)_linux_x64.*\.tar\.gz/\1/p')
+      if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
+          echo "The new version is same as the old version."
+          exit 0
+      fi
+      NIX_HASH=$(nix hash to-sri sha256:$(nix-prefetch-url $NEW_DOWNLOAD_URL))
+      update-source-version "omada-software-controller" "$NEW_VERSION" "$NIX_HASH" "$NEW_DOWNLOAD_URL"
+    '';
+  };
+
+  meta = with lib; {
+    description = "Omada Software Controller";
+    homepage = "https://www.tp-link.com/us/business-networking/omada-sdn-controller/omada-software-controller/";
+    downloadPage = "https://www.tp-link.com/us/support/download/omada-software-controller/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ pathob ];
+    platforms = [
+      "x86_64-linux"
+    ];
+    mainProgram = "omada";
+  };
+})
