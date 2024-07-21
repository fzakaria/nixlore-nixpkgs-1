From: "Tom Butler" <tom@r.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Option to allow containers to bind to an interface
Date: Sun, 21 Jul 2024 02:56:46 +0000
Message-ID: <328812.patch.71182584854e@nixpkgs.nixlore.dev>
In-Reply-To: <328812@nixpkgs.nixlore.dev>
References: <328812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328812/commits/71182584854e8edc98717b07bea3cb91d807a541
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    This adds the following option in `containers..forwardPorts`:

    ```
        forwardPorts = [
          {
            containerPort = 80;
            hostPort = 8080;
            protocol = "tcp";
            interfaces = [
              "lo"
            ];
          }

    ```

    A list of interfaces can be specified so that different services can listen on IP addresses.

    In addition, it allows the loopback interface to be bound
---
 .../virtualisation/nixos-containers.nix       | 96 ++++++++++++++-----
 nixos/tests/all-tests.nix                     |  1 +
 .../containers-portforward-interface.nix      | 72 ++++++++++++++
 3 files changed, 147 insertions(+), 22 deletions(-)
 create mode 100644 nixos/tests/containers-portforward-interface.nix

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 8892f2f15464..ed591091a9f7 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -110,16 +110,6 @@ let
         extraFlags+=" --network-veth"
       fi
 
-      if [ -n "$HOST_PORT" ]; then
-        OIFS=$IFS
-        IFS=","
-        for i in $HOST_PORT
-        do
-            extraFlags+=" --port=$i"
-        done
-        IFS=$OIFS
-      fi
-
       if [ -n "$HOST_BRIDGE" ]; then
         extraFlags+=" --network-bridge=$HOST_BRIDGE"
       fi
@@ -167,7 +157,6 @@ let
         --setenv LOCAL_ADDRESS="$LOCAL_ADDRESS" \
         --setenv HOST_ADDRESS6="$HOST_ADDRESS6" \
         --setenv LOCAL_ADDRESS6="$LOCAL_ADDRESS6" \
-        --setenv HOST_PORT="$HOST_PORT" \
         --setenv PATH="$PATH" \
         ${optionalString cfg.ephemeral "--ephemeral"} \
         ${optionalString (cfg.additionalCapabilities != null && cfg.additionalCapabilities != [])
@@ -247,6 +236,7 @@ let
           fi
         fi
         ${concatStringsSep "\n" (mapAttrsToList renderExtraVeth cfg.extraVeths)}
+
       ''
   );
 
@@ -363,7 +353,7 @@ let
           protocol = mkOption {
             type = types.str;
             default = "tcp";
-            description = "The protocol specifier for port forwarding between host and container";
+            description = "The protocol specifier for port forwarding between host and container. Possible values: tcp, tcp6, udp, udp6";
           };
           hostPort = mkOption {
             type = types.int;
@@ -374,13 +364,18 @@ let
             default = null;
             description = "Target port of container";
           };
+          interfaces = mkOption {
+            type = types.listOf types.str;
+            default = [];
+            description = "List of external interface names on the host to bind the port to. Defaults to all interfaces including lo";
+          };
         };
       });
       default = [];
-      example = [ { protocol = "tcp"; hostPort = 8080; containerPort = 80; } ];
+      example = [ { protocol = "tcp"; hostPort = 8080; containerPort = 80; interfaces = [ "eth0" "lo" ]; } ];
       description = ''
         List of forwarded ports from host to container. Each forwarded port
-        is specified by protocol, hostPort and containerPort. By default,
+        is specified by protocol, hostPort and containerPort and interfaces. By default,
         protocol is tcp and hostPort and containerPort are assumed to be
         the same if containerPort is not explicitly given.
       '';
@@ -805,6 +800,45 @@ in
 
         serviceConfig = serviceDirectives dummyConfig;
       };
+
+      portForwarding = with lib; concatLists (concatLists (forEach (filter (x: x.value.forwardPorts != []) (
+        (mapAttrsToList (name: cfg:  nameValuePair name cfg) config.containers))) (containerConfig:
+          forEach containerConfig.value.forwardPorts (port:
+            if port.interfaces == [] then [{
+              containerName = containerConfig.name;
+              hostPort = port.hostPort;
+              containerPort = port.containerPort;
+              interface = "";
+              protocol = port.protocol;
+            }] else forEach port.interfaces (interface:  {
+              containerName = containerConfig.name;
+              hostPort = port.hostPort;
+              containerPort = port.containerPort;
+              interface = interface;
+              protocol = port.protocol;
+            })
+      ))));
+
+      portForwardIps = portForward:
+        if lib.strings.hasSuffix portForward.protocol "6"
+        then
+          ''
+          HOST_IP=`ip -f inet6 addr show ${portForward.interface} | sed -En -e 's/.*inet6 ([0-9a-f:]+).*/\1/p'`
+          CONTAINER_IP=`machinectl status web | grep Address -A 1 | tail -n 1 | sed -En -e 's/\s+([0-9a-f:]+)\%/\1/p'
+          ''
+        else
+          ''
+          HOST_IP=`ip -f inet addr show ${portForward.interface} | sed -En -e 's/.*inet ([0-9.]+).*/\1/p'`
+          CONTAINER_IP=`machinectl status ${portForward.containerName} | grep Address -A 1 | sed -En -e 's/.*Address:\s+([0-9.]+).*/\1/p'`
+          '';
+
+      portForwardBind = portForward: if (portForward.interface != "") then ",bind=$HOST_IP" else "";
+
+      portForwardScript = portForward:
+        ''
+          ${portForwardIps portForward}
+          ${pkgs.socat}/bin/socat ${portForward.protocol}-listen:${toString portForward.hostPort},fork,reuseaddr${portForwardBind portForward} ${portForward.protocol}:$CONTAINER_IP:${toString portForward.containerPort}
+        '';
     in {
       warnings =
         (optional (config.virtualisation.containers.enable && versionOlder config.system.stateVersion "22.05") ''
@@ -851,15 +885,37 @@ in
                 restartIfChanged = containerConfig.restartIfChanged;
               }
             )
-        )) config.containers)
+          )) config.containers)
+        ++ (forEach portForwarding (portForward: {
+          name = "container@${portForward.containerName}-forward-${portForward.interface}-${toString portForward.hostPort}-${portForward.protocol}";
+          value = {
+            bindsTo = if portForward.interface != "" && portForward.interface != "lo" then ["sys-subsystem-net-devices-${portForward.interface}.device"] else [];
+            partOf = [ "container@${portForward.containerName}.service" ];
+            script = portForwardScript portForward;
+            description = "Port forwarding for container ${portForward.containerName} ${portForward.interface}:${toString portForward.hostPort}";
+            path = [ pkgs.iproute2 ];
+            environment.root = if config.containers.${portForward.containerName}.ephemeral then "/run/nixos-containers/%i" else "${stateDirectory}/%i";
+          } // (
+            optionalAttrs config.containers.${portForward.containerName}.autoStart
+              {
+                wantedBy = [ "machines.target" ];
+                wants = [ "network.target" ];
+                after = [ "network.target" ];
+                restartTriggers = [
+                  config.containers.${portForward.containerName}.path
+                  config.environment.etc."${configurationDirectoryName}/${portForward.containerName}.conf".source
+                ];
+                restartIfChanged = config.containers.${portForward.containerName}.restartIfChanged;
+              }
+            );
+        }))
       ));
 
       # Generate a configuration file in /etc/nixos-containers for each
       # container so that container@.target can get the container
       # configuration.
       environment.etc =
-        let mkPortStr = p: p.protocol + ":" + (toString p.hostPort) + ":" + (if p.containerPort == null then toString p.hostPort else toString p.containerPort);
-        in mapAttrs' (name: cfg: nameValuePair "${configurationDirectoryName}/${name}.conf"
+        mapAttrs' (name: cfg: nameValuePair "${configurationDirectoryName}/${name}.conf"
         { text =
             ''
               SYSTEM_PATH=${cfg.path}
@@ -868,9 +924,6 @@ in
                 ${optionalString (cfg.hostBridge != null) ''
                   HOST_BRIDGE=${cfg.hostBridge}
                 ''}
-                ${optionalString (length cfg.forwardPorts > 0) ''
-                  HOST_PORT=${concatStringsSep "," (map mkPortStr cfg.forwardPorts)}
-                ''}
                 ${optionalString (cfg.hostAddress != null) ''
                   HOST_ADDRESS=${cfg.hostAddress}
                 ''}
@@ -884,7 +937,6 @@ in
                   LOCAL_ADDRESS6=${cfg.localAddress6}
                 ''}
               ''}
-              INTERFACES="${toString cfg.interfaces}"
               MACVLANS="${toString cfg.macvlans}"
               ${optionalString cfg.autoStart ''
                 AUTO_START=1
@@ -910,7 +962,7 @@ in
 
       environment.systemPackages = [
         nixos-container
-      ];
+      ] ++ (if portForwarding != [] then [pkgs.socat] else []);
 
       boot.kernelModules = [
         "bridge"
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0852f2350e1d..69a1ef1c753c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -224,6 +224,7 @@ in {
   containers-nested = handleTest ./containers-nested.nix {};
   containers-physical_interfaces = handleTest ./containers-physical_interfaces.nix {};
   containers-portforward = handleTest ./containers-portforward.nix {};
+  containers-portforward-interface = handleTest ./containers-portforward-interface.nix {};
   containers-reloadable = handleTest ./containers-reloadable.nix {};
   containers-require-bind-mounts = handleTest ./containers-require-bind-mounts.nix {};
   containers-restart_networking = handleTest ./containers-restart_networking.nix {};
diff --git a/nixos/tests/containers-portforward-interface.nix b/nixos/tests/containers-portforward-interface.nix
new file mode 100644
index 000000000000..9b848af2cb41
--- /dev/null
+++ b/nixos/tests/containers-portforward-interface.nix
@@ -0,0 +1,72 @@
+let
+  hostIp = "192.168.0.1";
+  hostPort = 10080;
+  containerIp = "192.168.0.100";
+  containerPort = 80;
+in
+
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "containers-portforward-interface";
+  meta = {
+    maintainers = with lib.maintainers; [ aristid aszlig kampfschlaefer ianwookim ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    { imports = [ ../modules/installer/cd-dvd/channel.nix ];
+      virtualisation.writableStore = true;
+
+      containers.webserver =
+        { privateNetwork = true;
+          hostAddress = hostIp;
+          localAddress = containerIp;
+          forwardPorts = [ { protocol = "tcp"; hostPort = hostPort; containerPort = containerPort; interfaces = [ "eth0" ]; } ];
+          config =
+            { services.httpd.enable = true;
+              services.httpd.adminAddr = "foo@example.org";
+              networking.firewall.allowedTCPPorts = [ 80 ];
+            };
+        };
+
+
+      networking.interfaces.eth0.ipv4.addresses = [
+        { address = "192.168.0.1"; prefixLength = 24; }
+      ];
+
+      networking.interfaces.eth1.ipv4.addresses = [
+        { address = "192.168.2.1"; prefixLength = 24; }
+      ];
+
+      virtualisation.additionalPaths = [ pkgs.stdenv ];
+    };
+
+  testScript =
+    ''
+      container_list = machine.succeed("nixos-container list")
+      assert "webserver" in container_list
+
+      # Start the webserver container.
+      machine.succeed("nixos-container start webserver")
+
+      # wait two seconds for the container to start and the network to be up
+      machine.sleep(2)
+
+      # Since "start" returns after the container has reached
+      # multi-user.target, we should now be able to access it.
+      # ip = machine.succeed("nixos-container show-ip webserver").strip()
+      machine.succeed("ping -n -c1 ${hostIp}")
+      machine.fail("curl --fail --connect-timeout 2 http://${hostIp}:${toString hostPort}/ > /dev/null")
+
+      # This should pass and works outside tests
+      machine.succeed("curl --fail http://192.168.0.1:${toString hostPort}/ > /dev/null")
+
+      # Stop the container.
+      #machine.succeed("nixos-container stop webserver")
+      #machine.fail("curl --fail --connect-timeout 2 http://${hostIp}:${toString hostPort}/ > /dev/null")
+      #machine.fail("curl --fail --connect-timeout 2 http://127.0.0.1:${toString hostPort}/ > /dev/null")
+
+      # Destroying a declarative container should fail.
+      machine.fail("nixos-container destroy webserver")
+    '';
+
+})
