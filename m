From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Thu, 06 Jun 2024 13:33:18 +0000
Message-ID: <287236.rc1629548431@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1486864451@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1486864451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1629548431
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,418 @@
> [...]
>        default = { };
>        description = ''
> -        Attribute set of Netbird tunnels, each one will spawn a daemon listening on ...
> +        Attribute set of Netbird clients, each one will spawn an daemon listening on a chosen UDP port.
> +
> +        A single daemon is fully operational.
> +
> +        Multiple daemons will interfere with each other's DNS resolution, but otherwise should remain operational.

Custom DNS zone support is already implemented for self-hosted,
```sh
        ${pkgs.netbird}/bin/netbird-mgmt management \
        --dns-domain dns.domain
```
Will place every machine under dns.domain subdomain: `machine1.dns.domain`, `machine2.dns.domain`
