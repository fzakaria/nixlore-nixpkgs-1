From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Sat, 08 Mar 2025 00:12:00 +0000
Message-ID: <387173.rc1985864960@nixpkgs.nixlore.dev>
In-Reply-To: <387173.rc1985713591@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.rc1985713591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1985864960
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1108,165 +1109,213 @@ rec {
> [...]
> -          else [ shell rcfile ];
> -        config.WorkingDir = sandboxBuildDir;
> -        config.Env = lib.mapAttrsToList (name: value: "${name}=${value}") envVars;
> +      config = {
> +        # Run this image as the given uid/gid.
> +        User = "${toString uid}:${toString gid}";
> +        Env = lib.mapAttrsToList (name: value: "${name}=${value}") env;
> +        Entrypoint = [ nixShell ];

Added a new `writeImageStream` function to support this use case.
