From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glance: add environmentFile option
Date: Tue, 03 Jun 2025 21:11:29 +0000
Message-ID: <413373.rc2124937412@nixpkgs.nixlore.dev>
In-Reply-To: <413373.patch.3bddd16a376b@nixpkgs.nixlore.dev>
References: <413373@nixpkgs.nixlore.dev> <413373.patch.3bddd16a376b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413373#discussion_r2124937412
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
> @@ -100,14 +100,64 @@ in
> [...]
> +
> +        Alternatively, you can use a single file with environment variables,
> +        see `services.glance.environmentFile`.
>        '';
>      };
> 
> +    environmentFile = mkOption {
> +      type = types.nullOr types.path;

Question : is the content of the file going to end up in the nix store when using types.path ?
