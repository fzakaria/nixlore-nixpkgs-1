From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soarca: init at 1.1.0-beta-1-unstable-2024-12-19
Date: Sun, 30 Mar 2025 20:14:56 +0000
Message-ID: <367485.rc2020243095@nixpkgs.nixlore.dev>
In-Reply-To: <367485.patch.05ec7abf6fc9@nixpkgs.nixlore.dev>
References: <367485@nixpkgs.nixlore.dev> <367485.patch.05ec7abf6fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367485#discussion_r2020243095
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/soarca.nix b/nixos/modules/services/security/soarca.nix
> @@ -0,0 +1,117 @@
> [...]
> +          attrsOf (
> +            nullOr (oneOf [
> +              bool
> +              int
> +              str
> +            ])
> +          );
> +        options = { };

I think it would be nice to spec some options out instead of only providing examples

```suggestion
        options = {
          PORT = lib.mkOption {
            type = lib.types.int;
            description = "Set the exposed port of SOARCA.";
            default = 8080;
            example = lib.literalExpression "9000";
          };
          
          GIN_MODE = lib.mkOption {
            type = lib.types.str;
            description = "Set the GIN mode.";
            default = "release";
          };
          
          DATABASE = lib.mkOption {
            type = lib.types.bool;
            description = "Set if you want to run with an external database.";
            default = false;
          };
        };
```
