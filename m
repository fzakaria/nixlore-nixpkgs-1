From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefly-iii-data-importer: init at 1.5.4
Date: Sat, 03 Aug 2024 04:08:02 +0000
Message-ID: <331823.rc1702450447@nixpkgs.nixlore.dev>
In-Reply-To: <331823.rc1702276409@nixpkgs.nixlore.dev>
References: <331823@nixpkgs.nixlore.dev> <331823.rc1702276409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331823#discussion_r1702450447
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefly-iii-data-importer.nix b/nixos/tests/firefly-iii-data-importer.nix
> @@ -0,0 +1,27 @@
> [...]
> +          };
> +        };
> +      };
> +
> +    testScript = ''
> +      dataImporter.wait_for_unit("phpfpm-firefly-iii-data-importer.service")
> +      dataImporter.wait_for_unit("nginx.service")
> +      dataImporter.succeed("curl -fvvv -Ls http://localhost/token | grep 'Firefly III Data Import Tool'")

We'd have to generate a CSV during startup, I think? I'm not sure. If it's sending the correct html over it should be functional, but I'm a little wary of replicating CI tests here.
