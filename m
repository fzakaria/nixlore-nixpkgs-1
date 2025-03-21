From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restic: refactor, use finalAttrs pattern
Date: Fri, 21 Mar 2025 21:54:05 +0000
Message-ID: <391952.rc2008382157@nixpkgs.nixlore.dev>
In-Reply-To: <391952.rc2008376112@nixpkgs.nixlore.dev>
References: <391952@nixpkgs.nixlore.dev> <391952.rc2008376112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391952#discussion_r2008382157
X-GitHub-Login: nagy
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

There was a typo in my initial change, thanks for catching it. But I don't know about your suggestion. It seems like `rev` is the better choice because it already contains that prefix. Let's see what the maintainers are saying.
