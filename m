From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: re-implement using nsenter
Date: Thu, 02 Jan 2025 11:09:44 +0000
Message-ID: <370184.rc1900768162@nixpkgs.nixlore.dev>
In-Reply-To: <370184.rc1900763089@nixpkgs.nixlore.dev>
References: <370184@nixpkgs.nixlore.dev> <370184.rc1900763089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370184#discussion_r1900768162
X-GitHub-Login: DavHau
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

I specifically chose not to use writeShellApplication.I did implement it using it before, but then ended up setting the PATH manually as writeShellApplication just prepends it, which doesn't prevent you from forgetting dependencies, which is the whole point IMO.
Also, I disabled the shellcheck, because it significantly increases eval time as it pulls in the whole haskell toolchain.
Depending on haskell would also make it annoying to use breakpointHook on staging.
I'm happy to use `writeShellApplication` but I need to fix it first, so it supports a `pure` mode whre the PATH is fully overridden. Should I do this in this PR?
