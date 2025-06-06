From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Fri, 06 Jun 2025 17:25:49 +0000
Message-ID: <387173.rc2132586209@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r2132586209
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

Maybe this should be extracted into its own helper function and user-supplied via `extraContents` (with it added by default for backwards compatibility). That lets us drop the `includeBuildDerivation` parameter.

Should this belong in another file? Not sure how generalizable the `buildDerivation` binary is.
