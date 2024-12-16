From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Mon, 16 Dec 2024 21:25:32 +0000
Message-ID: <348290.rc1887604397@nixpkgs.nixlore.dev>
In-Reply-To: <348290.rc1887535801@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev> <348290.rc1887535801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#discussion_r1887604397
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/godns.nix b/nixos/modules/services/networking/godns.nix
> @@ -0,0 +1,87 @@
> [...]
> +        with secrets, consider using [sops-nix templates][1].
> +
> +        [1]: https://github.com/Mic92/sops-nix?tab=readme-ov-file#templates
> +      '';
> +      type = types.nullOr types.path;
> +    };
> +
> +    additionalRestartTriggers = mkOption {

When using something like `sops-nix` templates, the answer is sadly yes. Because the path of the generated template does not change even if the secret changes.
