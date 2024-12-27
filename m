From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 22:49:03 +0000
Message-ID: <368404.rc1898738845@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898402912@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898402912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898738845
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  zlib,
> +}:
> +let
> +  # Ghostty needs to be built with --release=fast, --release=debug and
> +  # --release=safe enable too many runtime safety checks.
> +  zig_hook = zig_0_13.hook.overrideAttrs {
> +    zig_default_flags = "-Dcpu=baseline -Doptimize=ReleaseFast --color off";
> +  };

> I strongly suggest for either the upstream application developer

[Upstream said ~ReleaseSafe~ ReleaseFast ~2 months ago](https://lobste.rs/s/ineb98/ghostty_1_0_is_coming#c_ro3yws).

> Both ReleaseSafe and Debug builds are very very slow due to additional runtime checks.

That's true for Debug, but please, whoever is reading this, don't take this as a general advise for `ReleaseSafe`. Perf impact highly depends on the application; it may as well be negligible or not matter at all (not the case here though, according to Mitchell).

E.g. an old anecdote of myself looking into the release mode for Zig distribution + some perf tests: https://github.com/ziglang/zig/issues/15194#issuecomment-1511228015

Edit: mistyped ReleaseFast for ReleaseSafe 👻
