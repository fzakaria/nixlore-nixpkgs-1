From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 14:09:07 +0000
Message-ID: <287236.rc1487924860@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487924860
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,336 @@
> [...]
>      misuzu
>      thubrecht
> +    nazarewk
>    ];
>    meta.doc = ./netbird.md;
>  
> +  imports = [
> +    (mkAliasOptionModule [ "services" "netbird" "tunnels" ] [ "services" "netbird" "clients" ])

```suggestion
    (mkRemovedOptionModule [ "services" "netbird" "tunnels" ] "The option `services.netbird.tunnels` has been renamed to `services.netbird.clients`")
```
I don't think that many people have already started to use the `tunnels` option, not much disturbance would happen with the removal
