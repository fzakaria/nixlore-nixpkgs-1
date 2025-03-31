From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: 4.2.3 -> 4.2.6, nixos/tests/netbox: Adjust tests for Netbox 4.2.5+
Date: Mon, 31 Mar 2025 17:29:02 +0000
Message-ID: <394329.rc2021444244@nixpkgs.nixlore.dev>
In-Reply-To: <394329.patch.42c621ba724e@nixpkgs.nixlore.dev>
References: <394329@nixpkgs.nixlore.dev> <394329.patch.42c621ba724e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394329#discussion_r2021444244
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -782,10 +782,10 @@ in {
> [...]
>    networking.networkmanager = handleTest ./networking/networkmanager.nix {};
> -  netbox_3_6 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_3_6; };
> -  netbox_3_7 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_3_7; };
> -  netbox_4_1 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_4_1; };
> -  netbox_4_2 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_4_2; };
> +  netbox_3_6 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_3_6; };
> +  netbox_3_7 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_3_7; };
> +  netbox_4_1 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_1; };

This test is also broken:
```
subtest: Can use the GraphQL API
machine: must succeed: curl -sSfL -H 'Accept: application/json' -H 'Content-Type: application/json' -H 'Authorization: Token 09ab908b1ec434e31a850df90e30a51ab77411fe' 'http://localhost/graphql/' --data '{"query": >
machine # [  201.049398] slapd[1109]: conn=1013 fd=12 ACCEPT from IP=[::1]:44832 (IP=[::]:389)
machine # [  201.050623] slapd[1109]: conn=1013 op=0 BIND dn="" method=128
machine # [  201.051452] slapd[1109]: conn=1013 op=0 RESULT tag=97 err=0 qtime=0.000017 etime=0.000058 text=
machine # [  201.052874] slapd[1109]: conn=1013 op=1 SRCH base="ou=accounts,ou=posix,dc=example,dc=org" scope=2 deref=0 filter="(uid=netbox)"
machine # [  201.054500] slapd[1109]: conn=1013 op=2 UNBIND
machine # [  201.055223] slapd[1109]: conn=1013 op=1 SEARCH RESULT tag=101 err=0 qtime=0.000020 etime=0.001669 nentries=0 text=
machine # [  201.057209] slapd[1109]: conn=1013 fd=12 closed
machine # [  201.059638] gunicorn[2461]: [ERROR@strawberry.execution] Cannot query field 'scope' on type 'PrefixType'. Did you mean 'role' or 'site'?
machine # [  201.060988] gunicorn[2461]: GraphQL request:8:9
machine # [  201.061603] gunicorn[2461]: 7 |         }
machine # [  201.062092] gunicorn[2461]: 8 |         scope {
machine # [  201.062652] gunicorn[2461]:   |         ^
machine # [  201.063124] gunicorn[2461]: 9 |           __typename
(finished: must succeed: curl -sSfL -H 'Accept: application/json' -H 'Content-Type: application/json' -H 'Authorization: Token 09ab908b1ec434e31a850df90e30a51ab77411fe' 'http://localhost/graphql/' --data '{"query">
Test "Can use the GraphQL API" failed with error: "'NoneType' object is not subscriptable"
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)
```
