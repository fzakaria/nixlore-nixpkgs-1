From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: add option to automatically generate self-signed cert
Date: Thu, 13 Feb 2025 03:09:19 +0000
Message-ID: <381636.patch.8ca8bf7a1786@nixpkgs.nixlore.dev>
In-Reply-To: <381636@nixpkgs.nixlore.dev>
References: <381636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381636/commits/8ca8bf7a1786fa99c08c1cb87e727cb0c365f4b4
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 53 +++++++++++++++++++++-
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/kanidm-generate-selfsigned.nix | 47 +++++++++++++++++++
 pkgs/servers/kanidm/generic.nix            |  3 ++
 4 files changed, 102 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/kanidm-generate-selfsigned.nix

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 12599379ff01..1596b2324241 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -241,6 +241,8 @@ in
       extraDescription = "If not set will receive a specific version based on stateVersion. Set to `pkgs.kanidm` to always receive the latest version, with the understanding that this could introduce breaking changes.";
     };
 
+    generateSelfSigned = mkEnableOption "the generation of a self-signed certificate for kanidm. Useful if kanidm is behind a reverse proxy.";
+
     serverSettings = mkOption {
       type = types.submodule {
         freeformType = settingsFormat.type;
@@ -684,7 +686,12 @@ in
 
         # Accumulate entities by name. Track corresponding entity types for later duplicate check.
         entitiesByName = foldl' (
-          acc: { type, name }: acc // { ${name} = (acc.${name} or [ ]) ++ [ type ]; }
+          acc:
+          { type, name }:
+          acc
+          // {
+            ${name} = (acc.${name} or [ ]) ++ [ type ];
+          }
         ) { } entities;
 
         assertGroupsKnown =
@@ -871,6 +878,11 @@ in
       in
       lib.mkDefault pkg;
 
+    services.kanidm.serverSettings = mkIf cfg.generateSelfSigned {
+      tls_chain = lib.mkDefault "/var/lib/kanidm/self-signed/chain.pem";
+      tls_key = lib.mkDefault "/var/lib/kanidm/self-signed/key.pem";
+    };
+
     environment.systemPackages = mkIf cfg.enableClient [ cfg.package ];
 
     systemd.tmpfiles.settings."10-kanidm" = {
@@ -933,6 +945,41 @@ in
       ];
     };
 
+    systemd.services.kanidm-generate-self-signed = mkIf cfg.generateSelfSigned {
+      description = "small script to generate a self-signed certificate for kanidm";
+      requiredBy = [ "kanidm.service" ];
+      before = [ "kanidm.service" ];
+      enableStrictShellChecks = true;
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+      script =
+        let
+          certtool = "${pkgs.gnutls.bin}/bin/certtool";
+          template_file = pkgs.writeText "kanidm-selfsigned-certtool-template" ''
+            cn = "${cfg.serverSettings.domain}"
+            expiration_days = -1
+            signing_key
+            encryption_key
+            tls_www_server
+          '';
+          inherit (cfg.serverSettings) tls_chain tls_key;
+          esc = lib.escapeShellArg;
+        in
+        ''
+          if [[ ! -f ${esc tls_chain} ]]; then
+            directories=("$(dirname ${esc tls_chain})" "$(dirname ${esc tls_key})")
+            mkdir -p "''${directories[@]}"
+            ${certtool} --generate-privkey --outfile=${esc tls_key} --key-type=rsa --sec-param=high
+            ${certtool} --generate-self-signed --load-privkey=${esc tls_key} --outfile=${esc tls_chain} --template=${template_file}
+            chmod 0500 "''${directories[@]}"
+            chmod 0400 ${esc tls_key} ${esc tls_chain}
+            chown kanidm:kanidm ${esc tls_key} ${esc tls_chain} "''${directories[@]}"
+          fi
+        '';
+    };
+
     systemd.services.kanidm-unixd = mkIf cfg.enablePam {
       description = "Kanidm PAM daemon";
       wantedBy = [ "multi-user.target" ];
@@ -1030,7 +1077,9 @@ in
 
     # These paths are hardcoded
     environment.etc = mkMerge [
-      (mkIf cfg.enableServer { "kanidm/server.toml".source = serverConfigFile; })
+      (mkIf cfg.enableServer {
+        "kanidm/server.toml".source = serverConfigFile;
+      })
       (mkIf options.services.kanidm.clientSettings.isDefined {
         "kanidm/config".source = clientConfigFile;
       })
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bcb00f3b067f..c257bc7338c6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -787,6 +787,7 @@ in
   kafka = handleTest ./kafka { };
   kanboard = runTest ./web-apps/kanboard.nix;
   kanidm = runTest ./kanidm.nix;
+  kanidm-generate-selfsigned = runTest ./kanidm-generate-selfsigned.nix;
   kanidm-provisioning = runTest ./kanidm-provisioning.nix;
   karma = runTest ./karma.nix;
   kavita = runTest ./kavita.nix;
diff --git a/nixos/tests/kanidm-generate-selfsigned.nix b/nixos/tests/kanidm-generate-selfsigned.nix
new file mode 100644
index 000000000000..a6323bf44fa1
--- /dev/null
+++ b/nixos/tests/kanidm-generate-selfsigned.nix
@@ -0,0 +1,47 @@
+{ kanidmPackage, pkgs, ... }:
+let
+  serverDomain = "kanidm.test";
+in
+{
+  name = "kanidm";
+  meta.maintainers = with pkgs.lib.maintainers; [
+    Flakebi
+    oddlama
+  ];
+
+  _module.args.kanidmPackage = pkgs.lib.mkDefault pkgs.kanidm;
+
+  nodes.server =
+    { pkgs, ... }:
+    {
+      services.kanidm = {
+        package = kanidmPackage;
+        enableServer = true;
+        generateSelfSigned = true;
+        serverSettings = {
+          origin = "https://${serverDomain}";
+          domain = serverDomain;
+          bindaddress = "[::]:443";
+          ldapbindaddress = "[::1]:636";
+        };
+      };
+
+      networking.hosts."::1" = [ serverDomain ];
+      networking.firewall.allowedTCPPorts = [ 443 ];
+
+      users.users.kanidm.shell = pkgs.bashInteractive;
+
+      environment.systemPackages = [
+        kanidmPackage
+        pkgs.openldap
+        pkgs.ripgrep
+      ];
+    };
+
+  testScript = ''
+    server.start()
+    server.wait_for_unit("kanidm.service")
+    with subtest("Test HTTP interface"):
+        server.wait_until_succeeds("curl -kLsf https://${serverDomain} | grep Kanidm")
+  '';
+}
diff --git a/pkgs/servers/kanidm/generic.nix b/pkgs/servers/kanidm/generic.nix
index 427388cb5652..84e15853cedd 100644
--- a/pkgs/servers/kanidm/generic.nix
+++ b/pkgs/servers/kanidm/generic.nix
@@ -139,6 +139,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       kanidm = nixosTests.kanidm.extend {
         modules = [ { _module.args.kanidmPackage = finalAttrs.finalPackage; } ];
       };
+      kanidm-generate-selfsigned = nixosTests.kanidm.extend {
+        modules = [ { _module.args.kanidmPackage = finalAttrs.finalPackage; } ];
+      };
       kanidm-provisioning = nixosTests.kanidm-provisioning.extend {
         modules = [ { _module.args.kanidmPackage = finalAttrs.finalPackage.withSecretProvisioning; } ];
       };
