From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] try: 0.2.0 -> 0.2.0-unstable-2025-02-25
Date: Fri, 16 May 2025 14:16:59 +0000
Message-ID: <407566.rc2093142612@nixpkgs.nixlore.dev>
In-Reply-To: <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
References: <407566@nixpkgs.nixlore.dev> <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407566#discussion_r2093142612
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
> @@ -1,37 +1,76 @@
> [...]
> +    makeWrapper
> +    autoreconfHook
> +    pandoc
> +    gcc9
> +    pandoc
> +    attr
> +    util-linux
> +    kmod

I guess these are detected but not used in build? We should separate executables for build and host, so if they are detected, the code should be patched to reference these packages from host (as long as you reference them directly like `${lib.getExe foo}` or `${foo}/bin/foo`)
