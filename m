From: "V3ntus" <29584664+V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] wazuh-agent: init at 4.7.3
Date: Mon, 06 May 2024 14:37:25 +0000
Message-ID: <309573.patch.ef6fc99dfcfb@nixpkgs.nixlore.dev>
In-Reply-To: <309573@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573/commits/ef6fc99dfcfbe426dd8cafdaf8d3a5561fc79873
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |   2 +
 nixos/modules/misc/ids.nix                    |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../security/wazuh/generate-agent-config.nix  | 169 ++++++++++++
 .../modules/services/security/wazuh/wazuh.nix | 121 +++++++++
 pkgs/by-name/wa/wazuh/package.nix             | 249 ++++++++++++++++++
 6 files changed, 544 insertions(+)
 create mode 100644 nixos/modules/services/security/wazuh/generate-agent-config.nix
 create mode 100644 nixos/modules/services/security/wazuh/wazuh.nix
 create mode 100644 pkgs/by-name/wa/wazuh/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 93a9da175b1e..8de9ffb1dcbf 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -175,6 +175,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [nh](https://github.com/viperML/nh), yet another Nix CLI helper. Available as [programs.nh](#opt-programs.nh.enable).
 
+- [wazuh-agent](https://github.com/wazuh/wazuh), an open source SIEM and XDR available as [services.wazuh.agent](#opt-services.wazuh.agent.enable).
+
 - [ALVR](https://github.com/alvr-org/alvr), a VR desktop streamer. Available as [programs.alvr](#opt-programs.alvr.enable)
 
 - [xdg-terminal-exec](https://github.com/Vladimir-csp/xdg-terminal-exec), the proposed Default Terminal Execution Specification.
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index f26917c0bad5..6e8eb2e16dab 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -356,6 +356,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      wazuh = 327;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -666,6 +667,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      wazuh = 327;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 36ab59020cc6..75f280a12072 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1277,6 +1277,7 @@
   ./services/security/vault.nix
   ./services/security/vault-agent.nix
   ./services/security/vaultwarden/default.nix
+  ./services/security/wazuh/wazuh.nix
   ./services/security/yubikey-agent.nix
   ./services/system/automatic-timezoned.nix
   ./services/system/bpftune.nix
diff --git a/nixos/modules/services/security/wazuh/generate-agent-config.nix b/nixos/modules/services/security/wazuh/generate-agent-config.nix
new file mode 100644
index 000000000000..621d8fd2e776
--- /dev/null
+++ b/nixos/modules/services/security/wazuh/generate-agent-config.nix
@@ -0,0 +1,169 @@
+{ cfg, pkgs }:
+pkgs.writeText "ossec.conf" ''
+<!--
+  Wazuh - Agent - Default configuration.
+  More info at: https://documentation.wazuh.com
+  Mailing list: https://groups.google.com/forum/#!forum/wazuh
+-->
+
+<ossec_config>
+  <client>
+    <server>
+      <address>${cfg.agent.managerIP}</address>
+      <port>${toString cfg.agent.managerPort}</port>
+    </server>
+    <config-profile>debian, debian8</config-profile>
+    <crypto_method>aes</crypto_method>
+  </client>
+
+  <client_buffer>
+    <!-- Agent buffer options -->
+    <disabled>no</disabled>
+    <queue_size>5000</queue_size>
+    <events_per_second>500</events_per_second>
+  </client_buffer>
+
+  <!-- Policy monitoring -->
+  <rootcheck>
+    <disabled>no</disabled>
+
+    <!-- Frequency that rootcheck is executed - every 12 hours -->
+    <frequency>43200</frequency>
+
+    <rootkit_files>/var/ossec/etc/shared/rootkit_files.txt</rootkit_files>
+    <rootkit_trojans>/var/ossec/etc/shared/rootkit_trojans.txt</rootkit_trojans>
+
+    <system_audit>/var/ossec/etc/shared/system_audit_rcl.txt</system_audit>
+    <system_audit>/var/ossec/etc/shared/system_audit_ssh.txt</system_audit>
+    <system_audit>/var/ossec/etc/shared/cis_debian_linux_rcl.txt</system_audit>
+
+    <skip_nfs>yes</skip_nfs>
+  </rootcheck>
+
+  <wodle name="open-scap">
+    <disabled>yes</disabled>
+    <timeout>1800</timeout>
+    <interval>1d</interval>
+    <scan-on-start>yes</scan-on-start>
+
+    <content type="xccdf" path="ssg-debian-8-ds.xml">
+      <profile>xccdf_org.ssgproject.content_profile_common</profile>
+    </content>
+    <content type="oval" path="cve-debian-oval.xml"/>
+  </wodle>
+
+  <wodle name="syscollector">
+    <disabled>no</disabled>
+    <interval>1h</interval>
+    <scan_on_start>yes</scan_on_start>
+    <hardware>yes</hardware>
+    <os>yes</os>
+    <network>yes</network>
+
+    <!-- Database synchronization settings -->
+    <synchronization>
+      <max_eps>10</max_eps>
+    </synchronization>
+  </wodle>
+
+  <!-- File integrity monitoring -->
+  <syscheck>
+    <disabled>no</disabled>
+
+    <!-- Frequency that syscheck is executed default every 12 hours -->
+    <frequency>43200</frequency>
+
+    <scan_on_start>yes</scan_on_start>
+
+    <!-- Directories to check  (perform all possible verifications) -->
+    <directories>/etc,/usr/bin,/usr/sbin</directories>
+    <directories>/bin,/sbin,/boot</directories>
+
+    <!-- Files/directories to ignore -->
+    <ignore>/etc/mtab</ignore>
+    <ignore>/etc/hosts.deny</ignore>
+    <ignore>/etc/mail/statistics</ignore>
+    <ignore>/etc/random-seed</ignore>
+    <ignore>/etc/random.seed</ignore>
+    <ignore>/etc/adjtime</ignore>
+    <ignore>/etc/httpd/logs</ignore>
+    <ignore>/etc/utmpx</ignore>
+    <ignore>/etc/wtmpx</ignore>
+    <ignore>/etc/cups/certs</ignore>
+    <ignore>/etc/dumpdates</ignore>
+    <ignore>/etc/svc/volatile</ignore>
+    <ignore>/sys/kernel/security</ignore>
+    <ignore>/sys/kernel/debug</ignore>
+
+    <!-- File types to ignore -->
+    <ignore type="sregex">.log$|.swp$</ignore>
+
+    <!-- Check the file, but never compute the diff -->
+    <nodiff>/etc/ssl/private.key</nodiff>
+
+    <skip_nfs>yes</skip_nfs>
+    <skip_dev>yes</skip_dev>
+    <skip_proc>yes</skip_proc>
+    <skip_sys>yes</skip_sys>
+
+    <!-- Nice value for Syscheck process -->
+    <process_priority>10</process_priority>
+
+    <!-- Maximum output throughput -->
+    <max_eps>50</max_eps>
+
+    <!-- Database synchronization settings -->
+    <synchronization>
+      <enabled>yes</enabled>
+      <interval>5m</interval>
+      <max_eps>10</max_eps>
+    </synchronization>
+  </syscheck>
+
+  <!-- Log analysis -->
+  <localfile>
+    <log_format>syslog</log_format>
+    <location>/var/ossec/logs/active-responses.log</location>
+  </localfile>
+
+  <localfile>
+    <log_format>syslog</log_format>
+    <location>/var/log/messages</location>
+  </localfile>
+
+  <localfile>
+    <log_format>syslog</log_format>
+    <location>/var/log/auth.log</location>
+  </localfile>
+
+  <localfile>
+    <log_format>syslog</log_format>
+    <location>/var/log/syslog</location>
+  </localfile>
+
+  <localfile>
+    <log_format>command</log_format>
+    <command>df -P</command>
+    <frequency>360</frequency>
+  </localfile>
+
+  <localfile>
+    <log_format>full_command</log_format>
+    <command>netstat -tan |grep LISTEN |grep -v 127.0.0.1 | sort</command>
+    <frequency>360</frequency>
+  </localfile>
+
+  <localfile>
+    <log_format>full_command</log_format>
+    <command>last -n 5</command>
+    <frequency>360</frequency>
+  </localfile>
+
+  <!-- Active response -->
+  <active-response>
+    <disabled>no</disabled>
+  </active-response>
+
+</ossec_config>
+${cfg.agent.extraConfig}
+''
diff --git a/nixos/modules/services/security/wazuh/wazuh.nix b/nixos/modules/services/security/wazuh/wazuh.nix
new file mode 100644
index 000000000000..cf14a65d9d50
--- /dev/null
+++ b/nixos/modules/services/security/wazuh/wazuh.nix
@@ -0,0 +1,121 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  wazuhUser = "wazuh";
+  wazuhGroup = wazuhUser;
+  stateDir = "/var/ossec";
+  cfg = config.services.wazuh;
+  pkg = config.services.wazuh.package;
+  generatedConfig = import ./generate-agent-config.nix { cfg = config.services.wazuh; pkgs = pkgs; };
+  rsyncPath = "${pkgs.rsync}/bin";
+in {
+  options = {
+    services.wazuh = {
+      agent = {
+        enable = mkEnableOption "Wazuh agent";
+
+        managerIP = mkOption {
+          type = types.str;
+          description = ''
+            The IP address or hostname of the manager. This is a required value.
+          '';
+          example = "192.168.1.2";
+        };
+
+        managerPort = mkOption {
+          type = types.int;
+          description = ''
+            The port the manager is listening on to receive agent traffic.
+          '';
+          example = 1514;
+          default = 1514;
+        };
+
+        extraConfig = mkOption {
+          type = types.lines;
+          description = ''
+            Extra configuration values to be appended to the bottom of ossec.conf.
+          '';
+          default = "";
+          example = ''
+          <!-- The added ossec_config root tag is required -->
+          <ossec_config>
+            <!-- Extra configuration options as needed -->
+          </ossec_config>
+          '';
+        };
+      };
+
+      package = mkOption {
+        default = pkgs.wazuh;
+        defaultText = literalExpression "pkgs.wazuh";
+        type = types.package;
+        description = ''
+        The Wazuh package to use.
+        '';
+      };
+    };
+  };
+
+  config = mkIf ( cfg.agent.enable ) {
+    environment.systemPackages = [ pkg ];
+
+    assertions = [
+      {
+        assertion = !( cfg.agent.managerIP == "" );
+        message = "services.wazuh.agent.managerIP must be set";
+      }
+      {
+        assertion = cfg.agent.managerPort > 0 && cfg.agent.managerPort <= 65535;
+        message = "services.wazuh.agent.managerPort is set to a port out of range";
+      }
+    ];
+
+    users.users.${ wazuhUser } = {
+      uid = config.ids.uids.wazuh;
+      group = wazuhGroup;
+      description = "Wazuh daemon user";
+      home = stateDir;
+    };
+
+    users.groups.${ wazuhGroup } = {
+      gid = config.ids.gids.wazuh;
+    };
+
+    systemd.tmpfiles.rules = [
+      "d ${stateDir} 0750 ${wazuhUser} ${wazuhGroup}"
+    ];
+
+    systemd.services.wazuh-agent = mkIf cfg.agent.enable {
+      path = [
+        "/run/current-system/sw"
+      ];
+      description = "Wazuh agent";
+      wants = [ "network-online.target" ];
+      after = [ "network.target" "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      preStart = ''
+        rsync -av --exclude '/etc/client.keys' --exclude '/logs/' ${pkg}/ ${stateDir}/
+        cp ${generatedConfig} ${stateDir}/etc/ossec.conf
+
+        find ${stateDir} -type f -exec chmod 644 {} \;
+        find ${stateDir} -type d -exec chmod 750 {} \;
+        chmod u+x ${stateDir}/bin/*
+        chmod u+x ${stateDir}/active-response/bin/*
+        chown -R ${wazuhUser}:${wazuhGroup} ${stateDir}
+      '';
+
+      serviceConfig = {
+        Type = "forking";
+        WorkingDirectory = stateDir;
+        ExecStart = "${stateDir}/bin/wazuh-control start";
+        ExecStop = "${stateDir}/bin/wazuh-control stop";
+        ExecReload = "${stateDir}/bin/wazuh-control reload";
+        KillMode = "process";
+        RemainAfterExit = "yes";
+      };
+    };
+  };
+}
diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
new file mode 100644
index 000000000000..2ca6cffc2595
--- /dev/null
+++ b/pkgs/by-name/wa/wazuh/package.nix
@@ -0,0 +1,249 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchurl
+, autoconf
+, automake
+, cmake
+, coreutils
+, curl
+, gcc
+, gnumake
+, libcxx
+, libgcc
+, libtool
+, openssl
+, perl
+, policycoreutils
+, python312
+, zstd
+}:
+let
+  dependencyVersion = "24";
+  fetcher =
+    ({ name, sha256 }: fetchurl {
+      url = "https://packages.wazuh.com/deps/${dependencyVersion}/libraries/sources/${name}.tar.gz";
+      inherit sha256;
+    });
+  dependencies = [
+    (fetcher
+      {
+        name = "cJSON";
+        sha256 = "678d796318da57d5f38075e74bbb3b77375dc3f8bb49da341ad1b43c417e8cc1";
+      })
+    (fetcher
+      {
+        name = "curl";
+        sha256 = "sha256-ULsVkySx7DjKdrM4ujcJ8MDahnhoChKp0wXx2Pcmsl0=";
+      })
+    (fetcher
+      {
+        name = "libdb";
+        sha256 = "sha256-fpxE6Mf9sYb/UhqNCFsb+mNNNC3Md37Oofv5qYq13F4=";
+      })
+    (fetcher
+      {
+        name = "libffi";
+        sha256 = "sha256-DpcfZLrMIglOifA0u6B1tA7MLCwpAO7NeuhYFf1sn2k=";
+      })
+    (fetcher
+      {
+        name = "libyaml";
+        sha256 = "sha256-NdqtYIs3LVzgmfc4wPIb/MA9aSDZL0SDhsWE5mTxN2o=";
+      })
+    (fetcher
+      {
+        name = "openssl";
+        sha256 = "sha256-konM9rgnYlaaGDrXGnRYcu/1HxCJx31YsMTvD3YeAog=";
+      })
+    (fetcher
+      {
+        name = "procps";
+        sha256 = "sha256-Ih85XinRvb5LrMnbOWAu7guuaFqTVDe+DX/rQuMZLQc=";
+      })
+    (fetcher
+      {
+        name = "sqlite";
+        sha256 = "sha256-5oUhY32eTmARVwfNfzUnWpLObQ/B/wTiLXu/DDk/j/E=";
+      })
+    (fetcher
+      {
+        name = "zlib";
+        sha256 = "sha256-2iKcKsAcVy1rAAhfu7sUE4LIGO0pKZCTFTUl+EsCew0=";
+      })
+    (fetcher
+      {
+        name = "audit-userspace";
+        sha256 = "sha256-6Coy5e35OwVRYOFLyX9B3q05KHklhR3ICnY44tTTBDQ=";
+      })
+    (fetcher
+      {
+        name = "msgpack";
+        sha256 = "sha256-BtY7zzKJbNCvVIDEARNLGtHBZv2E6+W0hueSEB7oVOI=";
+      })
+    (fetcher
+      {
+        name = "bzip2";
+        sha256 = "sha256-J2iO4DFqZLOeURssIkBwytl8OUpfcR+dBV/BgJ2JW80=";
+      })
+    (fetcher
+      {
+        name = "nlohmann";
+        sha256 = "sha256-zvsHk209W/3T78Xpu408gH1oEnO9rC6Ds9Z67y0RWMQ=";
+      })
+    (fetcher
+      {
+        name = "googletest";
+        sha256 = "sha256-jB6KCn8iHCEl6Z5qy3CdorpHJHa00FfFjeUEvr841Bc=";
+      })
+    (fetcher
+      {
+        name = "libpcre2";
+        sha256 = "sha256-0Lr8NXn6CvCjmVFYbt+jSeH0voPSi+2Gq+Cj/Es0/Po=";
+      })
+    (fetcher
+      {
+        name = "libplist";
+        sha256 = "sha256-iCeNS9/BvWo6GlWk89kzaD0nMroJz3p0n+jsjuxAbjw=";
+      })
+    (fetcher
+      {
+        name = "pacman";
+        sha256 = "sha256-9n3Tiir7NA19YDUNSbdamDp8TgGtdgIFaSDv6EnVsUM=";
+      })
+    (fetcher
+      {
+        name = "libarchive";
+        sha256 = "sha256-+GPzgurZ9hq8Vg/w6tC+OqnpW2+MYnVuHwNPTCOGunk=";
+      })
+    (fetcher
+      {
+        name = "popt";
+        sha256 = "sha256-1ogKBmIsoy3EqjmtXc977y+qgb2TGvvmS6Q0rY/uHao=";
+      })
+    (fetcher
+      {
+        name = "rpm";
+        sha256 = "sha256-TLxfyjwT3y3RUBLGi81SMH0omhvn6TxkjZ4P44ezFnA=";
+      })
+    (fetcher
+      {
+        name = "cpython";
+        sha256 = "sha256-Ct2yYX/g3PnnVvt9gOb1Uffqb/DCLIfcP8rTBva6yrA=";
+      })
+    (fetcher
+      {
+        name = "jemalloc";
+        sha256 = "sha256-KyLoWzUsffVQukCKQiUeUejf+myRqi4ftIBKsxf/vKA=";
+      })
+  ];
+in
+stdenv.mkDerivation rec {
+  pname = "wazuh-agent-build";
+  version = "4.7.3";
+
+  src = fetchFromGitHub {
+    owner = "wazuh";
+    repo = "wazuh";
+    rev = "v${version}";
+    sha256 = "sha256-h9gMAjE09f6nQ9zO7wdC+fspLKE6z5tlypHzdObJRGA=";
+  };
+
+  buildInputs = [
+    autoconf
+    automake
+    cmake
+    coreutils
+    curl
+    gcc
+    gnumake
+    libcxx
+    libtool
+    openssl
+    perl
+    policycoreutils
+    python312
+    zstd
+  ];
+
+  unpackPhase = with lib.strings; ''
+    mkdir -p $out/src/src/external
+    cp --no-preserve=all -rf $src/* $out/src
+    ${(concatStringsSep "\n" (map(dep: "tar -xzf ${dep} -C $out/src/src/external") dependencies))}
+  '';
+
+  patchPhase = ''
+    # Patch audit_userspace autogen.sh script
+    substituteInPlace $out/src/src/external/audit-userspace/autogen.sh \
+      --replace "cp INSTALL.tmp INSTALL" ""
+
+    # Required for OpenSSL to compile
+    # Patch the script to use the Nix store path directly for Perl
+    substituteInPlace $out/src/src/external/openssl/config \
+      --replace "/usr/bin/env" "env"
+
+    # Bypass check for tar file
+    touch $out/src/src/external/cpython.tar
+
+    cat << EOF > "$out/src/etc/preloaded-vars.conf"
+    USER_LANGUAGE="en"
+    USER_NO_STOP="y"
+    USER_INSTALL_TYPE="agent"
+    USER_DIR="$out"
+    USER_DELETE_DIR="n"
+    USER_ENABLE_ACTIVE_RESPONSE="y"
+    USER_ENABLE_SYSCHECK="y"
+    USER_ENABLE_ROOTCHECK="y"
+    USER_ENABLE_OPENSCAP="y"
+    USER_ENABLE_SYSCOLLECTOR="y"
+    USER_ENABLE_SECURITY_CONFIGURATION_ASSESSMENT="y"
+    USER_AGENT_SERVER_IP=127.0.0.1
+    USER_CA_STORE="no"
+    EOF
+
+    ln -sf ${libgcc.lib}/lib/libgcc_s.so.1 $out/src/src/libgcc_s.so.1
+    ln -sf ${libgcc.lib}/lib/libstdc++.so.6 $out/src/src/libstdc++.so.6
+  '';
+
+  configurePhase = ":";
+
+  buildPhase = ''
+    echo "Entering install phase"
+
+    echo "Running make deps..."
+    make -C $out/src/src deps
+
+    echo "Running make TARGET=agent..."
+    export OSSEC_LIBS="-lzstd"
+    make -C $out/src/src -j $(nproc) -d TARGET=agent INSTALLDIR=$out build
+  '';
+
+  fixupPhase = ":";
+
+  installPhase = ''
+    echo "Post install"
+    mkdir -p $out/{bin,etc/shared,queue,var,wodles,logs,lib,tmp,agentless,active-response}
+
+    # Bypass root check
+    substituteInPlace $out/src/install.sh \
+      --replace "Xroot" "Xnixbld"
+    chmod u+x $out/src/install.sh
+
+    # Allow files to copy over even if permissions are not changed
+    substituteInPlace $out/src/src/init/inst-functions.sh \
+      --replace "WAZUH_GROUP='wazuh'" "WAZUH_GROUP='nixbld'" \
+      --replace "WAZUH_USER='wazuh'" "WAZUH_USER='nixbld'"
+
+    cd $out/src # Must run install from src
+    INSTALLDIR=$out USER_DIR=$out ./install.sh binary-install
+
+    chmod u+x $out/bin/* $out/active-response/bin/*
+    rm -rf $out/src # Remove src
+  '';
+
+  meta = with lib; {
+    description = "Wazuh agent for NixOS";
+    homepage = "https://wazuh.com";
+    maintainers = with maintainers; [ V3ntus ];
+  };
+}
