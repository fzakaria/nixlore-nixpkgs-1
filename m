From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Fri, 07 Mar 2025 00:07:15 +0000
Message-ID: <387173.rc1984212032@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1984212032
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1108,165 +1103,204 @@ rec {
> [...]
> -    , run ? null
> +    {
> +      drv,
> +      name ? drv.name + "-env",
> +      tag ? null,
> +      uid ? 1000,
> +      gid ? 1000,
> +      homeDirectory ? "/build",

Is this supposed to be `/homeless-shelter`?

https://github.com/NixOS/nix/blob/2.26.2/src/libstore/unix/build/local-derivation-goal.cc#L110

There's a test to see if the home directory is writable by default though.
