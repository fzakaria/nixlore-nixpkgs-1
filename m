From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: re-implement using nsenter
Date: Thu, 02 Jan 2025 12:56:38 +0000
Message-ID: <370184.rc1900852611@nixpkgs.nixlore.dev>
In-Reply-To: <370184.rc1900770337@nixpkgs.nixlore.dev>
References: <370184@nixpkgs.nixlore.dev> <370184.rc1900770337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370184#discussion_r1900852611
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breakpointHook/package.nix b/pkgs/by-name/br/breakpointHook/package.nix
> @@ -1,6 +1,37 @@
> [...]
>  makeSetupHook {
>    name = "breakpoint-hook";
>    meta.broken = !stdenv.buildPlatform.isLinux;
> +  substitutions = {
> +    attach = "${attach}/bin/attach";
> +    # The default interactive shell in case $debugShell is not set in the derivation.
> +    # Can be overridden to zsh or fish, etc.
> +    debugShell = "${bashInteractive}/bin/bash";

It was confusing that this variable has the same name as the build time `debugShell` which is read by the hook. I changed it now.
