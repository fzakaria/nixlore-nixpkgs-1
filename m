From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sun, 10 Nov 2024 15:53:10 +0000
Message-ID: <344925.rc1835727642@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1835714902@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1835714902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1835727642
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -623,7 +623,46 @@ in
> [...]
> +              "AF_NETLINK" # used for network interface enumeration
> +              "AF_UNIX"
> +            ];
> +            RestrictNamespaces = true;
> +            RestrictRealtime = true;
> +            RestrictSUIDSGID = true;
> +            SystemCallArchitectures = "native";
> +            SystemCallFilter = [

Can you run `dmesg | grep audit` so we can see which syscall is required?

Edit: Easy enough to reproduce.

```
audit: type=1326 audit(1731254334.347:2): auid=4294967295 uid=71 gid=71 ses=4294967295 subj=kernel pid=311483 comm="postgres" exe="/nix/store/wc1a06ip2fajrjkfbw7cvxzw1c949a6g-postgresql-16.4/bin/postgres" sig=31 arch=c000003e syscall=330 compat=0 ip=0x7f7aea918dfb code=0x80000000
```

That is pkey_alloc according to https://x64.syscall.sh/

```
@pkey
    # System calls used for memory protection keys
    pkey_alloc
    pkey_free
    pkey_mprotect
