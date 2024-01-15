From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: Add authorizedKeyFiles option
Date: Mon, 15 Jan 2024 00:24:18 +0000
Message-ID: <277759.rc1451834653@nixpkgs.nixlore.dev>
In-Reply-To: <277759.patch.30036c3d109c@nixpkgs.nixlore.dev>
References: <277759@nixpkgs.nixlore.dev> <277759.patch.30036c3d109c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277759#discussion_r1451834653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -87,13 +87,32 @@ in
> [...]
> -      default = config.users.users.root.openssh.authorizedKeys.keys;
> -      defaultText = literalExpression "config.users.users.root.openssh.authorizedKeys.keys";
> -      description = lib.mdDoc ''
> -        Authorized keys for the root user on initrd.
> -      '';
> +    authorizedKeys = {
> +
> +      keys = mkOption {

I don't really like the stutter because of the twice keys. I would suggest to keep authorizedKeys and name the new option authorizedKeyFiles and also keep the location of the options.
