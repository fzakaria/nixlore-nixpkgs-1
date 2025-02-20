From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Thu, 20 Feb 2025 17:22:34 +0000
Message-ID: <372911.rc1964049910@nixpkgs.nixlore.dev>
In-Reply-To: <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev> <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#discussion_r1964049910
X-GitHub-Login: SuperSandro2000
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

Shouldn't that be open when the service is ready?
