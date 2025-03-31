From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: 4.2.3 -> 4.2.6, nixos/tests/netbox: Adjust tests for Netbox 4.2.5+
Date: Mon, 31 Mar 2025 17:29:30 +0000
Message-ID: <394329.rc2021444836@nixpkgs.nixlore.dev>
In-Reply-To: <394329.patch.42c621ba724e@nixpkgs.nixlore.dev>
References: <394329@nixpkgs.nixlore.dev> <394329.patch.42c621ba724e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394329#discussion_r2021444836
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -782,10 +782,10 @@ in {
> [...]
>    networking.networkd = handleTest ./networking/networkd-and-scripted.nix { networkd = true; };
>    networking.networkmanager = handleTest ./networking/networkmanager.nix {};
> -  netbox_3_6 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_3_6; };
> -  netbox_3_7 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_3_7; };
> -  netbox_4_1 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_4_1; };
> -  netbox_4_2 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_4_2; };
> +  netbox_3_6 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_3_6; };
> +  netbox_3_7 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_3_7; };

This test is broken:
```
subtest: Can use the GraphQL API
machine: must succeed: curl -sSfL -H 'Accept: application/json' -H 'Content-Type: application/json' -H 'Authorization: Token c34b86f977005c17f50d4132d56e971ecc81b774' 'http://localhost/graphql/' --data '{"query": >
machine # [  176.501317] slapd[1106]: conn=1013 fd=12 ACCEPT from IP=[::1]:36038 (IP=[::]:389)
machine # [  176.502556] slapd[1106]: conn=1013 op=0 BIND dn="" method=128
machine # [  176.504181] slapd[1106]: conn=1013 op=0 RESULT tag=97 err=0 qtime=0.000014 etime=0.000063 text=
machine # [  176.505258] slapd[1106]: conn=1013 op=1 SRCH base="ou=accounts,ou=posix,dc=example,dc=org" scope=2 deref=0 filter="(uid=netbox)"
machine # [  176.506610] slapd[1106]: conn=1013 op=1 SEARCH RESULT tag=101 err=0 qtime=0.000014 etime=0.000086 nentries=0 text=
machine # [  176.509059] slapd[1106]: conn=1013 op=2 UNBIND
machine # [  176.509862] slapd[1106]: conn=1013 fd=12 closed
machine # curl: (22) The requested URL returned error: 400
machine: output:
Test "Can use the GraphQL API" failed with error: "command `curl -sSfL -H 'Accept: application/json' -H 'Content-Type: application/json' -H 'Authorization: Token c34b86f977005c17f50d4132d56e971ecc81b774' 'http://l>
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)
```
