From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sun, 14 Jun 2026 19:46:17 +0000
Message-ID: <400845.rc3410126346@nixpkgs.nixlore.dev>
In-Reply-To: <400845.patch.988d274a1cb5@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.patch.988d274a1cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3410126346
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/rust-federation-tester.nix b/nixos/modules/services/matrix/rust-federation-tester.nix
> @@ -0,0 +1,145 @@
> [...]
> +          };
> +
> +          database_url = lib.mkOption {
> +            type = lib.types.str;
> +            description = ''
> +              URL pointing to the service's database.
> +            '';
> +          };

Can we make this default to a `sqlite`?


```suggestion
          database_url = lib.mkOption {
            type = lib.types.str;
            default = "sqlite:///var/lib/rust-federation-tester/db?mode=rwc";
            example = "postgres://localhost/db?currentSchema=schema";
            description = ''
              The database to store accounts and statistics.
            '';
          };
```
