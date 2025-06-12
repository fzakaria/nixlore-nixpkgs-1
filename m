From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zrepl: Improve tests
Date: Thu, 12 Jun 2025 14:37:19 +0000
Message-ID: <416118.rc2142948600@nixpkgs.nixlore.dev>
In-Reply-To: <416118.patch.638634668df9@nixpkgs.nixlore.dev>
References: <416118@nixpkgs.nixlore.dev> <416118.patch.638634668df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416118#discussion_r2142948600
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zrepl.nix b/nixos/tests/zrepl.nix
> @@ -1,76 +1,179 @@
> [...]
>          };
>        };
> -    };
> +
> +    target =
> +      { pkgs, ... }:
> +      {
> +        config = {

Running this test, I get:

```
evaluation warning: Module argument `nodes.target.config` is deprecated. Use `nodes.target` instead.
```

(it doesn't complain about `nodes.source.config` though lol?)

EDIT: https://github.com/NixOS/nixpkgs/pull/416118/files#r2142949715
