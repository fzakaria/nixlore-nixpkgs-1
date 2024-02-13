From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 10:59:47 +0000
Message-ID: <287236.rc1487629939@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1486864451@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1486864451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487629939
X-GitHub-Login: nazarewk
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

FYI:
> Hello[@nazarewk, we plan a custom DNS zone support coming next quarter. That would allow you to create custom domains for applications and peers

https://netbirdio.slack.com/archives/C02KHAE8VLZ/p1707820381270479?thread_ts=1707819591.188209&cid=C02KHAE8VLZ
