From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 07 Aug 2025 03:33:53 +0000
Message-ID: <416148.rc2258858026@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2258858026
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
> @@ -0,0 +1,30 @@
> [...]
> +      pangolinEnvironmentFile = "/etc/nixos/secrets/pangolin.env";
> +    };
> +  };
> +  # Traefik will throw an error after startup:
> +  # ERR Unable to obtain ACME certificate for domains error ..
> +  # since nixos.org does not have the correct DNS record.
> +  # This test will be expanded in te future to be more
> +  # comprehensive and work with services.Newt

`nixos/newt` is now a thing, and we can self-host an ACME server using the ACME test infrastructure. It would be nice if we at least had a basic test covering the entire stack.
