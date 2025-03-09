From: "sanzoghenzo" <sanzoghenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init
Date: Sun, 09 Mar 2025 15:44:18 +0000
Message-ID: <371091.rc1986353871@nixpkgs.nixlore.dev>
In-Reply-To: <371091.patch.00be00246b38@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev> <371091.patch.00be00246b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091#discussion_r1986353871
X-GitHub-Login: sanzoghenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rauthy.nix b/nixos/tests/rauthy.nix
> @@ -0,0 +1,38 @@
> [...]
> +          ensureUsers = [
> +            {
> +              name = "rauthy";
> +              ensureDBOwnership = true;
> +            }
> +          ];
> +        };
> +      };

The default rauthy settings is to use Hiqlite, so this is useless unless we set the following

```
services.rauthy.settings = {
  HIQLITE = false;
  DATABASE_URL = "postgresql://rauthy@localhost:5432/rauthy";
};
```
