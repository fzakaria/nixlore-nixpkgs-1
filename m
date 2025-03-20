From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Thu, 20 Mar 2025 18:23:41 +0000
Message-ID: <387173.rc2006216303@nixpkgs.nixlore.dev>
In-Reply-To: <387173.rc1985713591@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.rc1985713591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r2006216303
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

GitLab Runner K8s executor users can work around this by setting the `FF_KUBERNETES_HONOR_ENTRYPOINT` variable to `1`.

https://docs.gitlab.com/runner/configuration/feature-flags

Despite what the docs say, this doesn't seem to require also setting `FF_USE_LEGACY_KUBERNETES_EXECUTION_STRATEGY` to `1`.

https://gitlab.com/gitlab-org/gitlab-runner/-/issues/4125

You still need to use the added derivation override feature to set the static `PATH` on the container to include Bash, coreutils, and grep though since GitLab's doing something funny for setup or detection. The main job script will run the Nix shell shim though.
