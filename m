From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 09:48:14 +0000
Message-ID: <368404.rc1898402912@nixpkgs.nixlore.dev>
In-Reply-To: <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898402912
X-GitHub-Login: l0b0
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

_This is a question for the community, not a request:_ Might it be worth having separate fast, debug, and safe packages, possibly with a `release ? "fast" # or "debug", or "safe"` parameter? I guess the debug build might be useful for Ghostty users who want to file detailed bug reports, and from the [docs](https://github.com/Passw/ghostty-org-ghostty/blob/a8e5eef11cc67f87f445626f9ca2993373774bf8/PACKAGING.md#build-options) (my emphasis), it looks like the safe build would appeal to some users:

> `-Doptimize=ReleaseFast`: Build with optimizations enabled and safety checks disabled. This is the recommended build mode for distribution. **I'd prefer a safe build** but terminal emulators are performance-sensitive and the safe build is currently too slow. I plan to improve this in the future. Other build modes are available: `Debug`, `ReleaseSafe`, and `ReleaseSmall`.
