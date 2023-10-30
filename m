From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/guix: init module
Date: Mon, 30 Oct 2023 10:04:43 +0000
Message-ID: <264323.rc1375958447@nixpkgs.nixlore.dev>
In-Reply-To: <264323.patch.63955fb36bd0@nixpkgs.nixlore.dev>
References: <264323@nixpkgs.nixlore.dev> <264323.patch.63955fb36bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264323#discussion_r1375958447
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/guix-daemon.nix b/nixos/modules/services/system/guix-daemon.nix
> @@ -0,0 +1,72 @@
> [...]
> +        ];
> +        description = mdDoc ''
> +          List of urls to be used as substituters.
> +        '';
> +      };
> +
> +      cores = mkOption {
> +        type = with types; int;

Using `with types;` for everything is a bit overkill. Would you mind using `types.` when it's a simple type?

```suggestion
        type = types.ints.unsigned;
```
