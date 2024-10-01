From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Tue, 01 Oct 2024 07:15:49 +0000
Message-ID: <344925.rc1782235981@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1781712143@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1781712143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1782235981
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -622,7 +622,46 @@ in
> [...]
> +
> +            # Hardening
> +            CapabilityBoundingSet = [ "" ];
> +            DevicePolicy = "closed";
> +            PrivateTmp = true;
> +            ProtectHome = true;
> +            ProtectSystem = "strict";
> +            MemoryDenyWriteExecute = true;

The test is broken though:

```
machine # WARNING:  error during JITing: Permission denied
machine # [   14.012280] postgres[913]: [913] WARNING:  error during JITing: Permission denied
machine # ERROR:  failed to look up symbol "evalexpr_0_1": Failed to materialize symbols: { (main, { evalexpr_0_1, evalexpr_0_0 }) }
```

I confirmed that this gets fixed with `MemoryDenyWriteExecute = false;`.

I reduced `jit_above_cost` by a large factor for now on one of my databases to see if JIT is good now and so far it's looking reasonable:

```
matrix-synapse=# select sum(jit_functions) from pg_stat_statements where jit_functions > 0;
 sum  
------
 2175
(1 row)
```

(and my synapse is still usable).
