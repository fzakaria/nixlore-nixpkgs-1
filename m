From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restic: refactor, use finalAttrs pattern
Date: Fri, 21 Mar 2025 21:57:05 +0000
Message-ID: <391952.rc2008384673@nixpkgs.nixlore.dev>
In-Reply-To: <391952.rc2008376112@nixpkgs.nixlore.dev>
References: <391952@nixpkgs.nixlore.dev> <391952.rc2008376112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391952#discussion_r2008384673
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
> @@ -59,16 +55,19 @@ buildGoModule rec {
> [...]
> -  meta = with lib; {
> +  # The TestRestoreWithPermissionFailure test fails in Nix’s build sandbox
> +  checkFlags = [ "-skip=^TestRestoreWithPermissionFailure$|^TestMount$|^TestMountSameTimestamps$" ];
> +
> +  meta = {
>      homepage = "https://restic.net";
> -    changelog = "https://github.com/restic/restic/blob/${src.rev}/CHANGELOG.md";
> +    changelog = "https://github.com/restic/restic/blob/${finalAttrs.rev}/CHANGELOG.md";

When using `finalAttrs` pattern, if the package gets overridden with a `src` that doesn't contain an `rev`, then `meta.changelog` won't work. With `rec` this wasn't a problem, since it wouldn't update based on the override
