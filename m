From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Fri, 06 Jun 2025 17:40:17 +0000
Message-ID: <387173.rc2132604725@nixpkgs.nixlore.dev>
In-Reply-To: <387173.rc2132586209@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.rc2132586209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r2132604725
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1241,175 +1236,213 @@ rec {
> [...]
> +        ++ lib.optionals includeBuildDerivation [
> +          (lib.makeBinPath [
> +            # A binary that builds the derivation.
> +            (writeShellScriptBin "buildDerivation" ''
> +              exec ${lib.escapeShellArg (valueToString drv.drvAttrs.builder)} ${lib.escapeShellArgs (map valueToString drv.drvAttrs.args)}
> +            '')
> +          ])
> +        ]

Might belong in `pkgs/build-suport/dev-shell-tools`.

https://github.com/NixOS/nixpkgs/tree/5cba3626a0d411c2a1e7100ff8b4356bd215f78b/pkgs/build-support/dev-shell-tools

https://nixos.org/manual/nixpkgs/stable#chap-devShellTools
