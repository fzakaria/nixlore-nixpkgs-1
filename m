From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Sun, 12 Jan 2025 17:16:35 +0000
Message-ID: <373201.rc1912495535@nixpkgs.nixlore.dev>
In-Reply-To: <373201.r2545476559@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.r2545476559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1912495535
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -157,6 +157,30 @@ in
> [...]
> +          url = "https://github.com/NixOS/nixpkgs/archive/3f0a8ac25fb6.tar.gz";
> +          sha256 = "10i7fllqjzq171afzhdf2d9r1pk9irvmq5n55h92rc47vlaabvr4";
> +        }
> +      '';
> +      description = ''
> +        If set, the path to the Nixpkgs source that will be used by the
> +        `nixos-rebuild` tool to build the NixOS system, otherwise the default
> +        is to use the `<nixpkgs>` channel.

it is not sufficiently described for/if flakes are used. Consider adding what the default is, when flakes are used.

```suggestion
        is to use the nixpkgs NIX_PATH, or the flake input from where you're
        using 'lib.nixosSystem'.
```
