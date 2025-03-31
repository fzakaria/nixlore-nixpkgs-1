From: "felixzieger" <felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haven: init at 1.0.5
Date: Mon, 31 Mar 2025 15:25:05 +0000
Message-ID: <383897.rc2021264186@nixpkgs.nixlore.dev>
In-Reply-To: <383897.rc2018558222@nixpkgs.nixlore.dev>
References: <383897@nixpkgs.nixlore.dev> <383897.rc2018558222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383897#discussion_r2021264186
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/haven.nix b/nixos/modules/services/web-apps/haven.nix
> @@ -0,0 +1,246 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  defaultConfig = {

I like the idea of passing the .env file instead of repeating it here, but I came up with only two ways of doing so, neither of which I like.

1. Option: Parse `.env.example` into an attribute set and supply it via `systemd.services.haven.environment`. 
Problem: I couldn't find a parser for INI/.env files in Nixpkgs. I found [this](https://github.com/oceanlewis/env-utils/blob/471bd5f000d7d68c6376b74e82822dd0ea761b4a/default.nix#L91) but I don't think introducing a parser from outside Nixpkgs will make the service easier to maintain.

2. Option: Concat `.env.example` and `cfg.environmentFile` and supply it via `systemd.services.haven.serviceConfig.EnvironmentFile`
Problem: `cfg.environmentFile` can contain secrets and shouldn't be copied into the store. 

Do you have another idea for how to achieve this?
