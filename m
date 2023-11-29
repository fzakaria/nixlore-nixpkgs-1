From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kea: set StateDirectory (fixes #265826)
Date: Wed, 29 Nov 2023 04:23:39 +0000
Message-ID: <270811.patch.fa467ae8d09b@nixpkgs.nixlore.dev>
In-Reply-To: <270811@nixpkgs.nixlore.dev>
References: <270811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270811/commits/fa467ae8d09b47cec86b92a7d6d7c3bf0996cfc0
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Using #265826 as a starting point, add both a service-specific state
  directory and the the example state directory (/var/lib/kea). This
  addresses error messages like:

  kea-dhcp4[xx]: Unable to use interprocess sync lockfile (Read-only file system): /var/run/kea/logger_lockfile
---
 nixos/modules/services/networking/kea.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
index 2f922a026a3a..e30382416184 100644
--- a/nixos/modules/services/networking/kea.nix
+++ b/nixos/modules/services/networking/kea.nix
@@ -254,7 +254,6 @@ in
       DynamicUser = true;
       User = "kea";
       ConfigurationDirectory = "kea";
-      StateDirectory = "kea";
       UMask = "0077";
     };
   in mkIf (cfg.ctrl-agent.enable || cfg.dhcp4.enable || cfg.dhcp6.enable || cfg.dhcp-ddns.enable) (mkMerge [
@@ -300,6 +299,7 @@ in
         ExecStart = "${package}/bin/kea-ctrl-agent -c /etc/kea/ctrl-agent.conf ${lib.escapeShellArgs cfg.ctrl-agent.extraArgs}";
         KillMode = "process";
         Restart = "on-failure";
+        StateDirectory = "kea-ctrl-agent kea";
         RuntimeDirectory = "kea-ctrl-agent";
       } // commonServiceConfig;
     };
@@ -348,6 +348,7 @@ in
           "CAP_NET_BIND_SERVICE"
           "CAP_NET_RAW"
         ];
+        StateDirectory = "kea-dhcp4 kea";
         RuntimeDirectory = "kea-dhcp4";
       } // commonServiceConfig;
     };
@@ -394,6 +395,7 @@ in
         CapabilityBoundingSet = [
           "CAP_NET_BIND_SERVICE"
         ];
+        StateDirectory = "kea-dhcp6 kea";
         RuntimeDirectory = "kea-dhcp6";
       } // commonServiceConfig;
     };
@@ -439,6 +441,7 @@ in
         CapabilityBoundingSet = [
           "CAP_NET_BIND_SERVICE"
         ];
+        StateDirectory = "kea-dhcp-ddns kea";
         RuntimeDirectory = "kea-dhcp-ddns";
       } // commonServiceConfig;
     };
