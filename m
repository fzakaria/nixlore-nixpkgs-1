From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Sat, 04 Jan 2025 00:10:14 +0000
Message-ID: <335846.rc1902246063@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.eb4087160241@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.eb4087160241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1902246063
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/autotierfs.nix b/nixos/modules/services/autotierfs.nix
> @@ -0,0 +1,96 @@
> [...]
> +          "Tier 2" = {
> +            Path = "/mnt/tier2";
> +            Quota = "200GiB";
> +          };
> +        };
> +      };
> +    };
> +  };

```suggestion
      type = lib.types.submodule {
        freeformType  = format.type;
      };
      default = { };
      description = ''
        The contents of the configuration file for autotier.
        See the [autotier repo](https://github.com/45Drives/autotier#configuration) for supported values.
      '';
      example = lib.literalExpression ''
        {
          "/mnt/autotier" = {
            Global = {
              "Log Level" = 1;
              "Tier Period" = 1000;
              "Copy Buffer Size" = "1 MiB";
            };
            "Tier 1" = {
              Path = "/mnt/tier1";
              Quota = "30GiB";
            };
            "Tier 2" = {
              Path = "/mnt/tier2";
              Quota = "200GiB";
            };
          };
        };
      '';
    };
  };
```
