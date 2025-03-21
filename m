From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restic: refactor, use finalAttrs pattern
Date: Fri, 21 Mar 2025 22:22:00 +0000
Message-ID: <391952.rc2008414655@nixpkgs.nixlore.dev>
In-Reply-To: <391952.rc2008376112@nixpkgs.nixlore.dev>
References: <391952@nixpkgs.nixlore.dev> <391952.rc2008376112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391952#discussion_r2008414655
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

> Is that a typical use-case that you would overwrite it with a src without rev and then look at the changelog of that resulting derivation?

Not really, it is just a good practice to generally not use `src` in meta, since it could cause breakages, there are some discussions on it: #367739. But there are some people prefer `v${finalAttrs.version}` and people that prefer `${finalAttrs.src.tag}`, there is no consensus about it
