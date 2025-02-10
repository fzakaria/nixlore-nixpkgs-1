From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/networking: don't add hostname / FQDN entires to `/etc/hosts`
Date: Mon, 10 Feb 2025 20:32:58 +0000
Message-ID: <380987.patch.ac9cc5a39ae5@nixpkgs.nixlore.dev>
In-Reply-To: <380987@nixpkgs.nixlore.dev>
References: <380987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380987/commits/ac9cc5a39ae58e4f9f1c73ba634c554828b31274
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #362132 [1] removed multiple `/etc/hosts` entires mapping to the
same IPv6 loopback address (`::1`). However, a mapping from a
machine's hostname and FQDN still exists for a second IPv4 loopback
address (`127.0.0.2`).

This causes issues when using systemd's resolved: when any
`/etc/hosts` entry exists for a domain name being queried,
systemd-resolved only returns entires from the `/etc/hosts` database,
and no other records that can be obtained from DNS. In practice, this
means that a host trying to resolve its own FQDN (which is further
configured in the system's NixOS configuration through the
`networking.hostName` and `networking.domain` settings) will only
return its IPv4 loopback IP (`127.0.0.2`), but _no_ IPv6 address,
regardless of whether a AAAA-record exists.

    [root@myserver:~]# cat /etc/hosts
    127.0.0.1 localhost
    ::1 localhost
    127.0.0.2 myserver.example.org

    [root@myserver:~]# resolvectl query myserver.example.org
    myserver.example.org: 127.0.0.2

    -- Information acquired via protocol DNS in 6.1ms.
    -- Data is authenticated: yes; Data was acquired via local or encrypted transport: yes
    -- Data from: synthetic

This pull request removes such default hostname or FQDN hosts-entries
entirely. This is similar to the default configurations on AlmaLinux
or Fedora systems:

    root@myserver:~# cat /etc/hosts
    # Loopback entries; do not change.
    # For historical reasons, localhost precedes localhost.localdomain:
    127.0.0.1   localhost localhost.localdomain localhost4 localhost4.localdomain4
    ::1         localhost localhost.localdomain localhost6 localhost6.localdomain6
    # See hosts(5) for proper format and other examples:
    # 192.168.1.10 foo.example.org foo
    # 192.168.1.13 bar.example.org bar

It does not prevent users from defining any custom such entires for
the machine's public IPs, similar to the comment in the file above. We
don't have a good idea to determine what the proper public IPv4 and
IPv6 addresses are for a machine's FQDN, and as such this decision and
responsibility should be on the user.

[1]: https://github.com/NixOS/nixpkgs/pull/362132
---
 nixos/modules/config/networking.nix | 11 +----------
 nixos/tests/hostname.nix            |  7 -------
 2 files changed, 1 insertion(+), 17 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index cde3e99fe90f..84e55da472e3 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -24,6 +24,7 @@ in
           "192.168.0.2" = [ "fileserver.local" "nameserver.local" ];
         };
       '';
+      default = {};
       description = ''
         Locally defined maps of hostnames to IP addresses.
       '';
@@ -155,16 +156,6 @@ in
       '';
     }];
 
-    # These entries are required for "hostname -f" and to resolve both the
-    # hostname and FQDN correctly:
-    networking.hosts = let
-      hostnames = # Note: The FQDN (canonical hostname) has to come first:
-        lib.optional (cfg.hostName != "" && cfg.domain != null) "${cfg.hostName}.${cfg.domain}"
-        ++ lib.optional (cfg.hostName != "") cfg.hostName; # Then the hostname (without the domain)
-    in {
-      "127.0.0.2" = hostnames;
-    };
-
     networking.hostFiles = let
       # Note: localhostHosts has to appear first in /etc/hosts so that 127.0.0.1
       # resolves back to "localhost" (as some applications assume) instead of
diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index ddb894cfe522..f1d09b92b96e 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -56,13 +56,6 @@ let
         )
         assert "localhost" == machine.succeed("getent hosts ::1 | awk '{print $2}'").strip()
 
-        # 127.0.0.2 should resolve back to the FQDN and hostname:
-        fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
-        assert (
-            fqdn_and_host_name
-            == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
-        )
-
         assert "${fqdn}" == machine.succeed("getent hosts ${hostName} | awk '{print $2}'").strip()
       '';
     };
