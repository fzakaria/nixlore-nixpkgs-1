From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Sat, 15 Jun 2024 11:30:19 +0000
Message-ID: <319516.rc1641062177@nixpkgs.nixlore.dev>
In-Reply-To: <319516.rc1640430925@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.rc1640430925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1641062177
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -1,123 +1,152 @@
> [...]
> -      restrictTo = mkOption {
> -        description = "Accepted traffic will be forwarded only to this service. Set to `null` to allow forwarding to arbitrary addresses.";
> -        type = types.listOf (types.submodule hostPortSubmodule);
> -        default = [];
> +      restrictTo = lib.mkOption {
> +        description = ''
> +          Accepted traffic will be forwarded only to this service.
> +          Set to `null` to allow forwarding to arbitrary addresses.

The reference to null is a left-over from before we turned this option into a list, I removed that part.

Without any restrictions specified on the server, a client can indeed ask for any forwarding. Setting this option on the server, limits what a client can ask for.
