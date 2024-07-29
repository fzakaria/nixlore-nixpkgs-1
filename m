From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Mon, 29 Jul 2024 05:34:01 +0000
Message-ID: <318727.rc1694585413@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1685354139@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1685354139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1694585413
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -138,22 +245,52 @@ in
>    ###### Implementation
>  
>    config = mkIf cfg.enable {
> +    services.mysql = {
> +      enable = true;

As we're coming from a state were only sqlite was available for the NixOS module, all setups had DB and service itself on the same host anyways. So I would've been okay with leaving this for now and working on it later.
But given that @melvyn2 is already working on it, that's a nice feature indeed.
