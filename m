From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sat, 14 Dec 2024 05:34:35 +0000
Message-ID: <353651.rc1884817458@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1884817458
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,280 @@
> [...]
> +              Despite the name, this is not an update check endpoint, it is simply an announcement check endpoint.
> +
> +              Disabled by default.
> +            '';
> +          };
> +        };
> +      };
> +      default = { };

```suggestion
      default = { };
      apply = lib.filterAttrsRecursive (lib.const (v: v != null));
```
I also don't *think* we need to use `lib.converge` here, as `filterAttrsRecursive` should already handle that recursion
