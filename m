From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Thu, 20 Feb 2025 17:56:27 +0000
Message-ID: <372911.rc1964096855@nixpkgs.nixlore.dev>
In-Reply-To: <372911.rc1964049910@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev> <372911.rc1964049910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#discussion_r1964096855
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gokapi.nix b/nixos/tests/gokapi.nix
> @@ -0,0 +1,26 @@
> [...]
> +          enable = true;
> +          environment.GOKAPI_PORT = toString port;
> +        };
> +      };
> +
> +    testScript = ''
> +      machine.wait_for_unit("gokapi.service")
> +      machine.wait_for_open_port(${toString port})

Sorry, now that I thought about it some more I remember.

If the service has been super miss configured then it could start successfully but not run the right binary or something, I suppose.

And the wait on port is to ensure that the module settings are being passed to the binary correctly and it respects them.
