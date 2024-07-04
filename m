From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Thu, 04 Jul 2024 07:59:01 +0000
Message-ID: <323493.rc1665298554@nixpkgs.nixlore.dev>
In-Reply-To: <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1665298554
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -14,6 +14,8 @@
>      {
>        hash ? "",
>        pname,
> +      pnpmWorkspace ? "",
> +      prePnpmInstall ? "",

i think it would be much better to just use a built in phase here

i.e., if someone wants to set specific options or run arbitrary commands, they can just use `postConfigure`/`postInstall`/etc from `mkDerivation` rather than this (single) unique phase

this would require splitting up some of the internal phases here, namely when HOME, store-dir, and other defaults are applied - they should probably in the configurePhase
