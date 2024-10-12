From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sat, 12 Oct 2024 15:42:52 +0000
Message-ID: <344925.rc1797721449@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1783682106@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1783682106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1797721449
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -623,7 +623,46 @@ in
> [...]
> +
> +            # Hardening
> +            CapabilityBoundingSet = [ "" ];
> +            DevicePolicy = "closed";
> +            PrivateTmp = true;
> +            ProtectHome = true;
> +            ProtectSystem = "strict";
> +            MemoryDenyWriteExecute = lib.mkDefault (config.services.postgresql.settings.jit == "off");

```
MemoryDenyWriteExecute = lib.mkDefault (cfg.settings.jit == "off");
```

is what I meant.
