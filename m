From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Sun, 09 Mar 2025 12:08:00 +0000
Message-ID: <387727.rc1986305863@nixpkgs.nixlore.dev>
In-Reply-To: <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1986305863
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -277,6 +282,14 @@ let
> [...]
> +        # some version of this flag is required in all cross configurations
> +        # since it cannot be automatically detected
> +        ++
> +          lib.optionals
> +            ((!stdenv'.hostPlatform.isDarwin) && (!(stdenv'.buildPlatform.canExecute stdenv.hostPlatform)))
> +            [
> +              "LDFLAGS_EX_BE=-Wl,--export-dynamic"
> +            ]

It would be good to understand *why* this flag can't be detected automatically. Is it inherent to cross-compilation? Or is just a limitation of the build system?

In general, PostgreSQL's autoconf-based build system is not built for cross-compilation at all. But since v16, they also have a meson based build system. I have a branch locally which builds with meson for 16+. Didn't need that in the end, when enabling the build for `pkgsStatic`... but maybe it would be time to pick this up again?

Cross-compiling should work much better with meson.

Would support for v16+ be enough for your use-case? I assume that there is no need to build older versions for FreeBSD, because nobody is running those with nix there anyway, yet?
