From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 16:03:37 +0000
Message-ID: <345940.rc1786486433@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786486433
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,233 @@
> [...]
> +        assertion = cfg.secretsFile != null -> !(cfg.environment ? "AUTHENTIK_SECRET_KEY");
> +        message = "Possibly conflicting AUTHENTIK_SECRET_KEY definition in secretsFile and services.authentik.environment";
> +      }
> +    ];
> +
> +    systemd.services.authentik-server = {
> +      description = "Authentik server component";
> +      after = [ "network.target" ];

This only indicates that the networking stack has been _started_. For almost all services - this one included - it makes more sense to use `network-online.target`.
