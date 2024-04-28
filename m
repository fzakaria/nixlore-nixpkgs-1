From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tayga: add mappings option
Date: Sun, 28 Apr 2024 21:06:09 +0000
Message-ID: <307051.rc1582389373@nixpkgs.nixlore.dev>
In-Reply-To: <307051.rc1581492460@nixpkgs.nixlore.dev>
References: <307051@nixpkgs.nixlore.dev> <307051.rc1581492460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307051#discussion_r1582389373
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -103,13 +105,20 @@ in
> [...]
>          type = types.str;
>          default = "nat64";
> -        description = "Name of the nat64 tun device";
> +        description = "Name of the nat64 tun device.";
> +      };
> +
> +      mappings = mkOption {
> +        type = types.listOf types.str;

Neither IPv4 nor IPv6 addresses are accepted twice in the mapping by tayga. So I've changed the module and added a check.
