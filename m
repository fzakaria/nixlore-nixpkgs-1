From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nezha-agent: add some options for new features
Date: Wed, 09 Oct 2024 16:52:00 +0000
Message-ID: <347544.patch.61567875e5d1@nixpkgs.nixlore.dev>
In-Reply-To: <347544@nixpkgs.nixlore.dev>
References: <347544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347544/commits/61567875e5d112d5e6708da52d850a0b7a0d0556
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/nezha-agent.nix        | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/nezha-agent.nix b/nixos/modules/services/monitoring/nezha-agent.nix
index 7ebbc7f2f329..6b8d0f58177e 100644
--- a/nixos/modules/services/monitoring/nezha-agent.nix
+++ b/nixos/modules/services/monitoring/nezha-agent.nix
@@ -31,6 +31,20 @@ in
           Enable GPU monitoring.
         '';
       };
+      temperature = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Enable temperature monitoring.
+        '';
+      };
+      useIPv6CountryCode = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Use ipv6 countrycode to report location.
+        '';
+      };
       disableCommandExecute = lib.mkOption {
         type = lib.types.bool;
         default = true;
@@ -96,7 +110,7 @@ in
       startLimitBurst = 3;
       script = lib.concatStringsSep " " (
         [
-          "${cfg.package}/bin/agent"
+          "${lib.getExe cfg.package}"
           "--disable-auto-update"
           "--disable-force-update"
           "--password $(cat ${cfg.passwordFile})"
@@ -109,6 +123,8 @@ in
         ++ lib.optional cfg.skipProcess "--skip-procs"
         ++ lib.optional cfg.tls "--tls"
         ++ lib.optional cfg.gpu "--gpu"
+        ++ lib.optional cfg.temperature "--temperature"
+        ++ lib.optional cfg.useIPv6CountryCode "--use-ipv6-countrycode"
       );
       wantedBy = [ "multi-user.target" ];
     };
