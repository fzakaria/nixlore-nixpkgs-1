From: "Ionut Nechita" <ionut_n2001@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wildfly: init 24.0.1
Date: Sat, 08 Feb 2025 15:09:53 +0000
Message-ID: <380385.patch.6dec9eee60da@nixpkgs.nixlore.dev>
In-Reply-To: <380385@nixpkgs.nixlore.dev>
References: <380385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380385/commits/6dec9eee60daeb4d2b184dc1255ed1ae7e6e1d33
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: I82368c8c595dbb1c745a7ba09f05bf0211e433ed
Signed-off-by: Ionut Nechita <ionut_n2001@yahoo.com>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-servers/wildfly/builder.sh   |  67 +++++++
 .../services/web-servers/wildfly/default.nix  | 173 ++++++++++++++++++
 pkgs/by-name/wi/wildfly/package.nix           | 156 ++++++++++++++++
 4 files changed, 397 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/wildfly/builder.sh
 create mode 100644 nixos/modules/services/web-servers/wildfly/default.nix
 create mode 100644 pkgs/by-name/wi/wildfly/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6408c97d222f..884074c07020 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1633,6 +1633,7 @@
   ./services/web-servers/unit/default.nix
   ./services/web-servers/uwsgi.nix
   ./services/web-servers/varnish/default.nix
+  ./services/web-servers/wildfly/default.nix
   ./services/x11/clight.nix
   ./services/x11/colord.nix
   ./services/x11/desktop-managers/default.nix
diff --git a/nixos/modules/services/web-servers/wildfly/builder.sh b/nixos/modules/services/web-servers/wildfly/builder.sh
new file mode 100644
index 000000000000..ea9b481186d2
--- /dev/null
+++ b/nixos/modules/services/web-servers/wildfly/builder.sh
@@ -0,0 +1,67 @@
+set -e
+
+mkdir -p "$out"/bin
+
+cat > "$out"/bin/control <<EOF
+export PATH="$PATH":"$su"/bin
+
+start()
+{
+  su "$user" -s /bin/sh -c 'cd $serverDir; \
+
+  export JBOSS_JAVA_SIZING="\
+  -Xms$initialHeapMem \
+  -Xmx$maxHeapMem \
+  -XX:MetaspaceSize=$initialMetaspaceSize \
+  -XX:MaxMetaspaceSize=$maxMetaspaceSize"; \
+
+  $serverDir/bin/$wildflyMode.sh \
+  -c $wildflyConfig \
+  -b $wildflyBind \
+  -bmanagement $wildflyBindManagement \
+  '
+}
+
+preStart()
+{
+  su "$user" -s /bin/sh -c 'cd $serverDir; \
+
+  $serverDir/bin/add-user.sh \
+  -u $userAdmin \
+  -p $passwordAdmin \
+  '
+}
+
+if [ "$cleanBoot" == "1" ]; then
+  rm -rf "$serverDir"
+fi
+
+if [ ! -d "$serverDir" ]; then
+  mkdir -p "$serverDir"
+  cd "$serverDir"
+
+  cp -a "$wildfly"/opt/wildfly/* .
+
+  chown -R "$user":"$group" "$serverDir"
+  for i in \`find "$serverDir" -type d\`
+  do
+    chmod 775 -R "\$i" 2>/dev/null
+  done
+
+  for i in \`find "$serverDir" -type f\`
+  do
+    chmod 664 -R "\$i" 2>/dev/null
+  done
+
+  for i in \`find "$serverDir" -name "*.sh"\`
+  do
+    chmod 775 -R "\$i" 2>/dev/null
+  done
+  preStart
+fi
+
+start
+
+EOF
+
+chmod +x "$out"/bin/*
diff --git a/nixos/modules/services/web-servers/wildfly/default.nix b/nixos/modules/services/web-servers/wildfly/default.nix
new file mode 100644
index 000000000000..850104f1cf55
--- /dev/null
+++ b/nixos/modules/services/web-servers/wildfly/default.nix
@@ -0,0 +1,173 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+
+  cfg = config.services.wildfly;
+  wildfly = cfg.package;
+
+  wildflyService = pkgs.stdenv.mkDerivation {
+    name = "wildfly-server";
+    builder = ./builder.sh;
+    inherit wildfly;
+    inherit (pkgs) su;
+    inherit (cfg)
+      enable
+      cleanBoot
+      serverDir
+      user
+      group
+      userAdmin
+      passwordAdmin
+      initialHeapMem
+      maxHeapMem
+      initialMetaspaceSize
+      maxMetaspaceSize
+      wildflyConfig
+      wildflyMode
+      wildflyBind
+      wildflyBindManagement
+      ;
+  };
+
+  cleanupScript = pkgs.writeScript "wildfly-cleanup" ''
+    #!${pkgs.bash}/bin/bash
+    if [ "${toString cfg.cleanBoot}" == "1" ]; then
+      rm -rf ${cfg.serverDir}
+    fi
+  '';
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.wildfly = {
+
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to enable Wildfly.";
+      };
+
+      package = lib.mkPackageOption pkgs "wildfly-24-0-0" {
+        example = "wildfly-24-0-0";
+      };
+
+      cleanBoot = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Delete and install the server instance file location every time. No persistence.";
+      };
+
+      serverDir = lib.mkOption {
+        description = "Location of the server instance files";
+        default = "/opt/wildfly";
+        type = lib.types.str;
+      };
+
+      user = lib.mkOption {
+        default = "nobody";
+        description = "User account under which Wildfly runs.";
+        type = lib.types.str;
+      };
+
+      group = lib.mkOption {
+        default = "nogroup";
+        description = "Group account under which Wildfly runs.";
+        type = lib.types.str;
+      };
+
+      userAdmin = lib.mkOption {
+        default = "admin";
+        description = "Admin user who does the web management of Wildfly.";
+        type = lib.types.str;
+      };
+
+      passwordAdmin = lib.mkOption {
+        default = "wildfly";
+        description = "Password admin user who does the web management of Wildfly.";
+        type = lib.types.str;
+      };
+
+      initialHeapMem = lib.mkOption {
+        description = "Initial Heap memory.";
+        default = "400M";
+        type = lib.types.str;
+      };
+
+      maxHeapMem = lib.mkOption {
+        description = "Max Heap memory.";
+        default = "600M";
+        type = lib.types.str;
+      };
+
+      initialMetaspaceSize = lib.mkOption {
+        description = "Initial Metaspace size.";
+        default = "100M";
+        type = lib.types.str;
+      };
+
+      maxMetaspaceSize = lib.mkOption {
+        description = "Max Metaspace size.";
+        default = "300M";
+        type = lib.types.str;
+      };
+
+      wildflyConfig = lib.mkOption {
+        description = "Wildfly default config.";
+        default = "standalone-full.xml";
+        type = lib.types.str;
+      };
+
+      wildflyMode = lib.mkOption {
+        description = "Wildfly default mode.";
+        default = "standalone";
+        type = lib.types.str;
+      };
+
+      wildflyBind = lib.mkOption {
+        description = "Wildfly bind address.";
+        default = "0.0.0.0";
+        type = lib.types.str;
+      };
+
+      wildflyBindManagement = lib.mkOption {
+        description = "Wildfly bind management address.";
+        default = "127.0.0.1";
+        type = lib.types.str;
+      };
+
+    };
+
+  };
+
+  ###### implementation
+
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      systemd.services.wildfly = {
+        description = "WildFly Application Server";
+        script = "${wildflyService}/bin/control";
+        wantedBy = [ "multi-user.target" ];
+      };
+    })
+
+    (lib.mkIf ((!cfg.enable) && cfg.cleanBoot) {
+      system.activationScripts.wildflyCleanup = {
+        text = ''
+          ${cleanupScript}
+        '';
+        deps = [ ];
+      };
+    })
+  ];
+
+}
diff --git a/pkgs/by-name/wi/wildfly/package.nix b/pkgs/by-name/wi/wildfly/package.nix
new file mode 100644
index 000000000000..5dc13cbcc974
--- /dev/null
+++ b/pkgs/by-name/wi/wildfly/package.nix
@@ -0,0 +1,156 @@
+{
+  fetchurl,
+  jre,
+  lib,
+  stdenvNoCC,
+}:
+
+let
+  common =
+    {
+      version,
+      url,
+      hash,
+    }:
+    stdenvNoCC.mkDerivation (finalAttrs: {
+      pname = "wildfly";
+      inherit version;
+
+      src = fetchurl {
+        inherit url hash;
+      };
+
+      buildCommand = ''
+        mkdir -p "$out/opt"
+        tar xf "$src" -C "$out/opt"
+        mv "$out/opt/${finalAttrs.pname}-${finalAttrs.version}.Final" "$out/opt/${finalAttrs.pname}"
+        find "$out/opt/${finalAttrs.pname}" -name \*.sh -print0 | xargs -0 sed -i -e '/#!\/bin\/sh/aJAVA_HOME=${jre}'
+      '';
+
+      meta = {
+        description = "WildFly Application Server";
+        homepage = "https://www.wildfly.org/";
+        sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+        license = lib.licenses.asl20;
+        maintainers = with lib.maintainers; [ ionutnechita ];
+        platforms = jre.meta.platforms;
+      };
+    });
+in
+{
+  wildfly-24-0-1 = common {
+    version = "24.0.1";
+    url = "https://download.jboss.org/wildfly/24.0.1.Final/wildfly-24.0.1.Final.tar.gz";
+    hash = "sha256-eD88L5gHeYc6vHC8lRdRHWUGk2wbYRwCjnc+6R5U7o8=";
+  };
+  wildfly-24-0-0 = common {
+    version = "24.0.0";
+    url = "https://download.jboss.org/wildfly/24.0.0.Final/wildfly-24.0.0.Final.tar.gz";
+    hash = "sha256-S1EIR7QQUqJQn3i/QJnvVbGnBNqzRPn0M7cG+W9ioAo=";
+  };
+  wildfly-23-0-2 = common {
+    version = "23.0.2";
+    url = "https://download.jboss.org/wildfly/23.0.2.Final/wildfly-23.0.2.Final.tar.gz";
+    hash = "sha256-ZSX2NyqNvduE1+OkZtvvHgRiU8K81oLCn9D0wexgb8Q=";
+  };
+  wildfly-23-0-1 = common {
+    version = "23.0.1";
+    url = "https://download.jboss.org/wildfly/23.0.1.Final/wildfly-23.0.1.Final.tar.gz";
+    hash = "sha256-ViLmK/IQ+YPRZ4/RSy0hixNEbKg6gPBLvozcbqJ2lF4=";
+  };
+  wildfly-23-0-0 = common {
+    version = "23.0.0";
+    url = "https://download.jboss.org/wildfly/23.0.0.Final/wildfly-23.0.0.Final.tar.gz";
+    hash = "sha256-rJ4fyByvQay/kWJtb2XNr1K1ScZgHN9d+Jpt/oKGfSE=";
+  };
+  wildfly-22-0-1 = common {
+    version = "22.0.1";
+    url = "https://download.jboss.org/wildfly/22.0.1.Final/wildfly-22.0.1.Final.tar.gz";
+    hash = "sha256-CNHkIDMdC2rWw2pN14KhEBUsq/ojQ55uzZp8TVC//QE=";
+  };
+  wildfly-22-0-0 = common {
+    version = "22.0.0";
+    url = "https://download.jboss.org/wildfly/22.0.0.Final/wildfly-22.0.0.Final.tar.gz";
+    hash = "sha256-r1OBtU1CbuEsUtkEaM8OTQ7grB0XNP9jptKzdZU2APk=";
+  };
+  wildfly-21-0-2 = common {
+    version = "21.0.2";
+    url = "https://download.jboss.org/wildfly/21.0.2.Final/wildfly-21.0.2.Final.tar.gz";
+    hash = "sha256-6AnBq+lD+CfaZ1qqAzinuDbayMPwJCPnNHdaSz7Jcqw=";
+  };
+  wildfly-21-0-1 = common {
+    version = "21.0.1";
+    url = "https://download.jboss.org/wildfly/21.0.1.Final/wildfly-21.0.1.Final.tar.gz";
+    hash = "sha256-6LB1xEL0baseIJhcRSLYepbWzBLIyfnnwy7CQbNIFB0=";
+  };
+  wildfly-21-0-0 = common {
+    version = "21.0.0";
+    url = "https://download.jboss.org/wildfly/21.0.0.Final/wildfly-21.0.0.Final.tar.gz";
+    hash = "sha256-VFTcdQwG/QUkV9MvWnujUrL7EWAv159PF4kEbTLaDZ8=";
+  };
+  wildfly-20-0-1 = common {
+    version = "20.0.1";
+    url = "https://download.jboss.org/wildfly/20.0.1.Final/wildfly-20.0.1.Final.tar.gz";
+    hash = "sha256-Y87WkMBRSfRE6NBBjB12q4KUHR43Y+9MSbDEPeX5Wuc=";
+  };
+  wildfly-20-0-0 = common {
+    version = "20.0.0";
+    url = "https://download.jboss.org/wildfly/20.0.0.Final/wildfly-20.0.0.Final.tar.gz";
+    hash = "sha256-QD7qoh6S1ccADC8ZYeEqxQWUlkj7wiKa9WXk78rtjew=";
+  };
+  wildfly-19-1-0 = common {
+    version = "19.1.0";
+    url = "https://download.jboss.org/wildfly/19.1.0.Final/wildfly-19.1.0.Final.tar.gz";
+    hash = "sha256-Ph1/PWxIlrGAf5UkvmbMk34VZgHADPGiBWq24jzB8+c=";
+  };
+  wildfly-19-0-0 = common {
+    version = "19.0.0";
+    url = "https://download.jboss.org/wildfly/19.0.0.Final/wildfly-19.0.0.Final.tar.gz";
+    hash = "sha256-AOAR+Iw2sw3PYe0cVOtvXWT2vtkDnjd0aE+hUjKOZTU=";
+  };
+  wildfly-18-0-1 = common {
+    version = "18.0.1";
+    url = "https://download.jboss.org/wildfly/18.0.1.Final/wildfly-18.0.1.Final.tar.gz";
+    hash = "sha256-VEmOnBaynH8KLLq5Htq237niACJZ7gfG0SR8I9wMu2w=";
+  };
+  wildfly-18-0-0 = common {
+    version = "18.0.0";
+    url = "https://download.jboss.org/wildfly/18.0.0.Final/wildfly-18.0.0.Final.tar.gz";
+    hash = "sha256-1Muy6eHjP6qd8vt9REZQJF9Lw+0A9Xl8L4tRWRWgH+M=";
+  };
+  wildfly-17-0-1 = common {
+    version = "17.0.1";
+    url = "https://download.jboss.org/wildfly/17.0.1.Final/wildfly-17.0.1.Final.tar.gz";
+    hash = "sha256-KBK0O2yOYfLXZKEtWhHeeUgUYbjKxRQ06nMO5ZhdON4=";
+  };
+  wildfly-17-0-0 = common {
+    version = "17.0.0";
+    url = "https://download.jboss.org/wildfly/17.0.0.Final/wildfly-17.0.0.Final.tar.gz";
+    hash = "sha256-i8WmeiRmHUTam88L3YT9KPf1H6Pcr+SylSPO9oNtmHA=";
+  };
+  wildfly-16-0-0 = common {
+    version = "16.0.0";
+    url = "https://download.jboss.org/wildfly/16.0.0.Final/wildfly-16.0.0.Final.tar.gz";
+    hash = "sha256-ZeyIgcBz4f2gvikwN+t8jRmzjW5X+DBECG053ECiY4U=";
+  };
+  wildfly-15-0-1 = common {
+    version = "15.0.1";
+    url = "https://download.jboss.org/wildfly/15.0.1.Final/wildfly-15.0.1.Final.tar.gz";
+    hash = "sha256-fwINZ0lehg5xmujuOLycnrbl30L7TU5Zg0MSQ8LzvwY=";
+  };
+  wildfly-15-0-0 = common {
+    version = "15.0.0";
+    url = "https://download.jboss.org/wildfly/15.0.0.Final/wildfly-15.0.0.Final.tar.gz";
+    hash = "sha256-UqQcoONtxBgAIU5qj04AMidkdymYBOanGbof/jXTepI=";
+  };
+  wildfly-14-0-1 = common {
+    version = "14.0.1";
+    url = "https://download.jboss.org/wildfly/14.0.1.Final/wildfly-14.0.1.Final.tar.gz";
+    hash = "sha256-4SCS7GpuBIv2ltWiPDZ0kotB3cP4EAFu8+c1Stefx0Y=";
+  };
+  wildfly-14-0-0 = common {
+    version = "14.0.0";
+    url = "https://download.jboss.org/wildfly/14.0.0.Final/wildfly-14.0.0.Final.tar.gz";
+    hash = "sha256-X90fjY06HHq3awzXsNTh2NwruOOOgtTtHwj40BiqURo=";
+  };
+}
