From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Sat, 16 Mar 2024 00:13:45 +0000
Message-ID: <292459.rc1526982089@nixpkgs.nixlore.dev>
In-Reply-To: <292459.patch.d86fc14f8bb7@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.patch.d86fc14f8bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1526982089
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -116,14 +108,18 @@ in gcc11Stdenv.mkDerivation rec {
> [...]
> +
> +    # Dependencies that can be either static or dynamic.
> +    (fmt_9.override { enableShared = !static; }) # DCGM's build uses the static outputs regardless of enableShared
> +    (yaml-cpp.override { inherit static; stdenv = gcc11Stdenv; })
> +
> +    # TODO: Dependencies that DCGM's CMake hard-codes to be static-only.
> +    (jsoncpp.override { enableStatic = true; })
> +    (libevent.override { sslSupport = false; static = true; })

Ok there's actually one more concern I didn't raise before in relation to the static/dynamic packages and overrides: I think it's desirable to avoid ad hoc overrides (e.g. overrides in let-in expressions or as here) and directly consume the top-level attributes instead. This way it's easier to override dependencies and to control them from overlays. For instance, instead of an ad hoc `libevent-nossl-static` in a `let-in` we could have dedicated an attribute with the same name in `pkgs`.

I'd also check if the build works with all overrides removed. I'd test `pkgs.dcgm` and `pkgsStatic.dcgm`.

By avoiding all this overspecification in `dcgm/default.nix` we keep the package more configurable/overridable. That said, I've no idea what the original motivation behind all of these flags was, so you probably know better
