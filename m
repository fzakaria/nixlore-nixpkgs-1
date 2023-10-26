From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curl: fix build failures due to needing to propagate frameworks
Date: Thu, 26 Oct 2023 16:14:46 +0000
Message-ID: <263598.rc1373423012@nixpkgs.nixlore.dev>
In-Reply-To: <263598.patch.c2a623b52a1f@nixpkgs.nixlore.dev>
References: <263598@nixpkgs.nixlore.dev> <263598.patch.c2a623b52a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263598#discussion_r1373423012
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -246,4 +246,106 @@ rec {
> [...]
> +            # the contents of `nix-support`, which will be customized for the requested SDK.
> +            while IFS=$'\t\n' read -r outputName pkgOutputPath; do
> +              mkdir -p "''${!outputName}"
> +
> +              for targetPath in "$pkgOutputPath"/*; do
> +                targetName=$(basename "$targetPath")
> +
> +                # `nix-support` is special-cased because any propgated inputs need their SDK

```suggestion
                # `nix-support` is special-cased because any propagated inputs need their SDK
```
