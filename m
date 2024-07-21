From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/xdg/*: disable by default
Date: Sun, 21 Jul 2024 17:52:54 +0000
Message-ID: <327703.rc1685785755@nixpkgs.nixlore.dev>
In-Reply-To: <327703.patch.429ceb9fc363@nixpkgs.nixlore.dev>
References: <327703@nixpkgs.nixlore.dev> <327703.patch.429ceb9fc363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327703#discussion_r1685785755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/icons.nix b/nixos/modules/config/xdg/icons.nix
> @@ -1,23 +1,22 @@
> [...]
>  
>    options = {
> -    xdg.icons.enable = mkOption {
> -      type = types.bool;
> -      default = true;
> +    xdg.icons.enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;

Generally, :+1: 

We can remove it from minimal profile then.

Also will probably need to add it Plasma.

And write a release notes entry so that people rolling their own DEs are not blindsided.
