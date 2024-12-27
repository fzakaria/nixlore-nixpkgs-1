From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 22:22:23 +0000
Message-ID: <368404.rc1898733112@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898402912@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898402912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898733112
X-GitHub-Login: andrewrk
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

Speaking for the Zig project, the intention is for the upstream application developer to get first choice of the optimization mode. The Ghostty project does not choose one, however, since it uses this line:

https://github.com/ghostty-org/ghostty/blob/v1.0.0/build.zig#L49

This means that it falls to the distribution to choose the preferred optimization mode, and NixOS already has a default Zig policy that covers applications which do not populate [the preferred_optimize_mode field](https://ziglang.org/documentation/0.13.0/std/#std.Build.StandardOptimizeOptionOptions). This is specified here:

https://github.com/NixOS/nixpkgs/blob/b5d21ab69d341ff8d06498d3b39b38160533293f/pkgs/development/compilers/zig/0.13/hook.nix#L16

If Ghostty contributors want to prefer a specific optimization mode, then I suggest to edit that line in build.zig, communicating which optimization mode you want. The default NixOS hook, if I understand correctly, will already respect it.

If either party has a suggestion to the Zig build system API to help facilitate this "negotiation" between application maintainers and system package maintainers to go more smoothly, please let me know.

> Might it be worth having separate fast, debug, and safe packages, possibly with a release ? "fast" # or "debug", or "safe" parameter?

I strongly suggest for either the upstream application developer, or NixOS package maintainer to make this choice, rather than passing it onto the system users.
