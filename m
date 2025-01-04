From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: re-implement using nsenter
Date: Sat, 04 Jan 2025 00:04:29 +0000
Message-ID: <370184.rc1902244643@nixpkgs.nixlore.dev>
In-Reply-To: <370184.patch.d7d59e137cdd@nixpkgs.nixlore.dev>
References: <370184@nixpkgs.nixlore.dev> <370184.patch.d7d59e137cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370184#discussion_r1902244643
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breakpointHook/package.nix b/pkgs/by-name/br/breakpointHook/package.nix
> @@ -1,6 +1,38 @@
> [...]
>    name = "breakpoint-hook";
>    meta.broken = !stdenv.buildPlatform.isLinux;
> +  substitutions = {
> +    attach = "${attach}/bin/attach";
> +    # The default interactive shell in case $debugShell is not set in the derivation.
> +    # Can be overridden to zsh or fish, etc.
> +    # This shell is also used to load the env variables before the $debugShell is started.
> +    bashInteractive = "${bashInteractive}/bin/bash";

lib.getExe
