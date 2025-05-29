From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Thu, 29 May 2025 07:50:57 +0000
Message-ID: <411530.rc2113417314@nixpkgs.nixlore.dev>
In-Reply-To: <411530.rc2113388930@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.rc2113388930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2113417314
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/encrypted-dns-server.nix b/nixos/tests/encrypted-dns-server.nix
> @@ -0,0 +1,35 @@
> [...]
> +          };
> +        };
> +      };
> +    };
> +
> +    testScript = ''
> +      server.wait_for_unit("encrypted-dns-server")
> +      server.wait_until_succeeds("ss --numeric --processes --listening | grep -q ${toString dnscryptServicePort}")

Thanks ! This is why `NixOS/nixpkgs` should be the used as an example to build new things, when you're out of inspiration, just look for similar thigns in it, there's a lot of chance you'll find what you're looking for.
