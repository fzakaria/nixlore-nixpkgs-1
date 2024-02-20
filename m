From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Tue, 20 Feb 2024 09:14:21 +0000
Message-ID: <289934.rc1495478325@nixpkgs.nixlore.dev>
In-Reply-To: <289934.patch.88d637c6dd82@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.patch.88d637c6dd82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1495478325
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -0,0 +1,216 @@
> [...]
> +        };
> +
> +        bucket = lib.mkOption {
> +          type = lib.types.str;
> +          default = "";
> +          description = lib.mdDoc "InfluxDB bucket in which to store data.";
> +        };
> +      };

```suggestion
        token = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
          description = lib.mdDoc "Authentication token for connecting to InfluxDB.";
        };

        org = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
          description = lib.mdDoc "InfluxDB organisation under which to store data.";
        };

        bucket = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
          description = lib.mdDoc "InfluxDB bucket in which to store data.";
        };
      };
```
