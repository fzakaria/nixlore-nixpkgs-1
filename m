From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Sat, 27 Jul 2024 17:13:03 +0000
Message-ID: <328669.rc1693991569@nixpkgs.nixlore.dev>
In-Reply-To: <328669.rc1693637252@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.rc1693637252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1693991569
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dependency-track.nix b/nixos/modules/services/web-apps/dependency-track.nix
> @@ -0,0 +1,602 @@
> [...]
> +        services.dependency-track.${optionName}:
> +          ${toString value}
> +          is a Nix path, but should be a string, since Nix
> +          paths are copied into the world-readable Nix store.
> +      ''
> +    else
> +      value;
> +

It doesn't break agenix, so I would assume this also doesn't break sops-nix.
