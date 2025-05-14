From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Wed, 14 May 2025 16:52:16 +0000
Message-ID: <387173.rc2089360154@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r2089360154
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1241,175 +1236,213 @@ rec {
> [...]
>        uid ? 1000,
>        gid ? 1000,
> +      # Default to `/build` instead of a non-existent `/homeless-shelter` for backwards compatibility.
> +      #
> +      # https://github.com/NixOS/nix/issues/6379
>        homeDirectory ? "/build",
> -      shell ? bashInteractive + "/bin/bash",
> +      shell ? lib.getExe bashInteractive,

Need to switch to just `bash` now that it's interactive by default.

https://github.com/NixOS/nixpkgs/pull/379368
