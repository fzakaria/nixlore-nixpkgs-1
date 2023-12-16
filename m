From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ssh3: init at 0.1.7, nixos/ssh3: init
Date: Sat, 16 Dec 2023 16:45:47 +0000
Message-ID: <274704.rc1428858306@nixpkgs.nixlore.dev>
In-Reply-To: <274704.patch.43c45f828393@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev> <274704.patch.43c45f828393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704#discussion_r1428858306
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/ssh3-server.nix b/nixos/modules/services/networking/ssh/ssh3-server.nix
> @@ -0,0 +1,77 @@
> [...]
> +              type = types.int;
> +              description = lib.mdDoc ''
> +                Port to listen to.
> +              '';
> +            };
> +          };
> +        });
> +        default = [ { addr = "0.0.0.0"; port = 22; } { addr = "[::1]"; port = 22; } ];

```suggestion
        default = [ { addr = "0.0.0.0"; port = 22; } { addr = "[::]"; port = 22; } ];
```
