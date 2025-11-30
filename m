From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Sun, 30 Nov 2025 15:43:25 +0000
Message-ID: <387274.rc2573978405@nixpkgs.nixlore.dev>
In-Reply-To: <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r2573978405
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,435 @@
> [...]
> +        ];
> +        proxy_protocol = false;
> +      }
> +    ];
> +
> +    systemd.services.matrix-authentication-service = rec {
> +      after = optional cfg.createDatabase "postgresql.service" ++ cfg.serviceDependencies;
> +      wants = after;

I think `postgresql.service` (and possibly all of `cfg.serviceDependencies`) belongs in `systemd.services.matrix-authentication-service.required` instead. That way if `postgresql.service` goes down then so does `matrix-authentication-service.service`.
