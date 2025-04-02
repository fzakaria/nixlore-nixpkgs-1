From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Wed, 02 Apr 2025 04:43:16 +0000
Message-ID: <387173.rc2024059752@nixpkgs.nixlore.dev>
In-Reply-To: <387173.rc1984212032@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.rc1984212032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r2024059752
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

Turns out this is for backwards compatibility with another prior bug.

https://github.com/NixOS/nix/issues/6379

@infinisil do we need to add `mkdir -p ${homeDirectory}` to the fake root commands to ensure it exists when not the default of `/build` (the sandbox build directory)?

Or do we purposely not want to create it so that people can specify something like `/homeless-shelter` to get a non-existent home directory?
