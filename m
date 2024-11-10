From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sun, 10 Nov 2024 15:58:16 +0000
Message-ID: <344925.rc1835728712@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1835714902@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1835714902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1835728712
X-GitHub-Login: Ma27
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

A quick check gives me

```
vm # [   30.985080] audit: type=1326 audit(1731254105.832:2): auid=4294967295 uid=71 gid=71 ses=4294967295 subj=kernel pid=939 comm="postgres" exe="/nix/store/wc1a06ip2fajrjkfbw7cvxzw1c949a6g-postgresql-16.4/bin/postgres" sig=31 arch=c000003e syscall=330 compat=0 ip=0x7f0d72d04dfb code=0x80000000
```

Syscall 330 is `pkey_alloc` on x86_64-linux, so I think we'll need `@pkey` in the system call filter declaration. Haven't checked if the MemoryDenyWriteExecute stuff is also a a thing here, I think I've seen that with nodejs processes before, so we may want to check.

Can't promise that I'll be able to file a PR tonight, perhaps you'll have to wait until tomorrow.
