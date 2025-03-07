From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Fri, 07 Mar 2025 21:08:40 +0000
Message-ID: <387173.rc1985713591@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1985713591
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

One thing to note is that this still won't work with the GitLab Runner K8s executor because it ignores the entrypoint.

https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container#define-a-command-and-arguments-when-you-create-a-pod

> __Note:__
> The `command` field corresponds to `ENTRYPOINT`, and the `args` field corresponds to `CMD` in some container runtimes.

Call path of the executor:

- `kubernetes/executor.Run` ([code](https://gitlab.com/gitlab-org/gitlab-runner/-/blob/18d15a068d2482b78f085eee0229350a6a6c7da9/executors/kubernetes/kubernetes.go#L565-575))
   - `kubernetes/executor.runWithAttach` ([code](https://gitlab.com/gitlab-org/gitlab-runner/-/blob/18d15a068d2482b78f085eee0229350a6a6c7da9/executors/kubernetes/kubernetes.go#L769-797))
      - `kubernetes/executor.getContainerInfo` ([code](https://gitlab.com/gitlab-org/gitlab-runner/-/blob/18d15a068d2482b78f085eee0229350a6a6c7da9/executors/kubernetes/kubernetes.go#L991-1003))
         - This generates a K8s command (so a Docker `ENTRYPOINT`) of `sh -c '(/detect/shell/path.sh /stage/script/path.sh 2>&1 | tee) &`.
      - `kubernetes/executor.runInContainer` ([code](https://gitlab.com/gitlab-org/gitlab-runner/-/blob/18d15a068d2482b78f085eee0229350a6a6c7da9/executors/kubernetes/kubernetes.go#L2777-2798))
         - Uses the K8s command from `kubernetes/executor.getContainerInfo`.

We can't determine all environment variables to set on the container's `config.Env` at build time because shell hooks may export environment variables as well as perform I/O (e.g. install [pre-commit hooks](https://pre-commit.com)). This will cause ones that perform I/O to fail in the build sandbox.

My team doesn't use the K8s executor so this is an acceptable tradeoff for us since it retains the full `nix-shell`/`mkShell` feature set in the container.

---

Rather than the `extraPackages` approach to add to `PATH` which was previously rejected, we should have `buildNixShellImage` and `buildLayeredImage` (or a new function) accept a `stream*Image` derivation as an input.

That way, people can override attributes on the `stream*Image` derivation (e.g. append more things to `streamDrv.config.Env.PATH`) and then pass it to a `build*Image` to do the final compression.

This would support the GitLab Runner K8s executor and other weird use cases by making the helpers composable.
