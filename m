From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependabot-cli: 1.41.0 -> 1.57.0, pin image dependencies
Date: Sun, 03 Nov 2024 19:57:30 +0000
Message-ID: <352866.rc1827055097@nixpkgs.nixlore.dev>
In-Reply-To: <352866.patch.393342adfe7b@nixpkgs.nixlore.dev>
References: <352866@nixpkgs.nixlore.dev> <352866.patch.393342adfe7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352866#discussion_r1827055097
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependabot-cli/package.nix b/pkgs/by-name/de/dependabot-cli/package.nix
> @@ -16,28 +44,38 @@ buildGoModule {
> [...]
>        --zsh <($out/bin/dependabot completion zsh)
> +
> +    # Create a wrapper that pins the docker images that are depended upon
> +    makeWrapper $out/bin/dependabot $out/bin/dependabot-pinned \
> +      --run "docker load --input ${updateJobProxy}" \
> +      --add-flags "--proxy-image=dependabot-update-job-proxy:${tag}" \
> +      --run "docker load --input ${updaterGitHubActions}" \
> +      --add-flags "--updater-image=dependabot-updater-github-actions:${tag}"

Could this be a [separate output](https://github.com/NixOS/nixpkgs/pull/352866#issuecomment-2452142605), or behind a feature flag like `withDockerImages`?
