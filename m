From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Sat, 03 Jan 2026 15:31:55 +0000
Message-ID: <416720.rc2658979399@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2658952994@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2658952994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2658979399
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -2,160 +2,177 @@
> [...]
> +        "Resolve"
> +        "DNSOverTLS"
> +      ]
> +    )
> +  ];
>  
>    options = {
> +    services.resolved = {

Oh, good point. 

Is there an agreed goal of all of systems being under `systemd` or not?

Say, `homed` is also just under `services` https://search.nixos.org/options?channel=unstable&show=services.homed.enable&query=homed

But say network and sysusers are under `systemd`.

I don't really mind either way, but don't know what is the right option.
