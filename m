From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 23:07:07 +0000
Message-ID: <319516.rc1640430925@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640430925
X-GitHub-Login: h7x4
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

I know you have not edited this description, but could we have a look into what the original author was trying to say here? AFAIK, `null` is not an accepted value. Is arbitrary traffic accepted by default?
