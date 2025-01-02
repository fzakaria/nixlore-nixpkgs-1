From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: re-implement using nsenter
Date: Thu, 02 Jan 2025 11:03:09 +0000
Message-ID: <370184.rc1900763089@nixpkgs.nixlore.dev>
In-Reply-To: <370184.patch.d7d59e137cdd@nixpkgs.nixlore.dev>
References: <370184@nixpkgs.nixlore.dev> <370184.patch.d7d59e137cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370184#discussion_r1900763089
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breakpointHook/package.nix b/pkgs/by-name/br/breakpointHook/package.nix
> @@ -1,6 +1,37 @@
> [...]
> +  makeSetupHook,
> +  procps,
> +  util-linux,
> +  writeShellScriptBin,
> +}:
> +
> +let
> +  attach = writeShellScriptBin "attach" ''

I'd say pkgs.writeShellApplication is preferred here. It will also run `shellcheck` on top and already has an argument for extending $PATH.
