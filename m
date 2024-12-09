From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 07:26:57 +0000
Message-ID: <347797.rc1875493737@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1875493737
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,543 @@
> [...]
> +        If you don't require multiple instances of VPP you can define just the one.
> +      '';
> +      example = {
> +        main = {
> +          enable = true;
> +          group = "vpp-main";
> +          settings = { };
> +        };

Two things about the instance name here - this is more of a personal preference, but I find it good practice to quote any arbitrary `<name>` sections like
```nix
services.vpp.instances."main" = {...};
```
I find it helps greatly with code readability, especially since most nix syntax highlighters make quoted text a different color.

When it comes to `example` here I think it might be a trade off, since while looking at the source its quoted and highlighted, but I'm not sure if that shows up in the docs unless you use `literalExpression` - either it's easier to read the source, or it shows up in the docs for the end user. I could be wrong about that rendering though.

Second thing, you seem to use `<name>` pretty much everywhere except on line 114, where you have it as `<instances>` - I would just make sure it's consistent across the whole module.
