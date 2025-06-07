From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 07 Jun 2025 12:19:02 +0000
Message-ID: <391544.rc2133792163@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133792163
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1143,6 +1151,32 @@ let
> [...]
> +              defs = defsFinal;
> +            }
> +          else
> +            {
> +              headError = null;
> +              value = mergedValue;
> +              valueMeta = { };
> +            }

```suggestion
            }
            // {
              inherit type;
            }
          else
            {
              headError = null;
              value = mergedValue;
              valueMeta = {
                inherit type;
              };
            }
```
