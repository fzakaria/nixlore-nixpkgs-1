From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sat, 01 Feb 2025 06:37:16 +0000
Message-ID: <370444.rc1938212481@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1929720477@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1929720477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1938212481
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,184 @@
> [...]
> +                      '';
> +                      type = lib.types.str;
> +                    };
> +                  };
> +                })
> +              );
> +            };
> +            prompts = lib.mkOption {

attrValues always generates the prompts in lexicographical order. so it should be the same every time (at least for implementation that take this from bash). Prompts just take an input and output a string. so there is no real need to have a fixed order?
