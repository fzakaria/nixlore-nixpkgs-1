From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Sun, 30 Nov 2025 17:29:41 +0000
Message-ID: <387274.rc2574302328@nixpkgs.nixlore.dev>
In-Reply-To: <387274.rc2573978405@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.rc2573978405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r2574302328
X-GitHub-Login: Ma27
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

It doesn't propagate a stop (that does PartOf and BindsTo IIRC), but it does propagate a restart. IIRC wants only propagates a start action though, no?

That being said, systemd recommends against doing this unless you have a strong reason for it since it can easily lead to unexpected results. And I'd expect modern software to be able to deal with a restart postgresql service for instance.
