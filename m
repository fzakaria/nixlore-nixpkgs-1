From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefly-iii-data-importer: init at 1.5.4
Date: Fri, 02 Aug 2024 20:09:33 +0000
Message-ID: <331823.rc1702276409@nixpkgs.nixlore.dev>
In-Reply-To: <331823.patch.3ddb35bb60df@nixpkgs.nixlore.dev>
References: <331823@nixpkgs.nixlore.dev> <331823.patch.3ddb35bb60df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331823#discussion_r1702276409
X-GitHub-Login: MinerSebas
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

Ideally this would test if it could import a csv, but as this would be annoying to setup, I would not block merging this PR.
Perhaps add a TODO to test actual importing?
