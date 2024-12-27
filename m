From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 23:03:44 +0000
Message-ID: <368404.rc1898741684@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898402912@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898402912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898741684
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

> [Upstream said ReleaseSafe ~2 months ago](https://lobste.rs/s/ineb98/ghostty_1_0_is_coming#c_ro3yws).

The linked comment says:

>  we currently recommend **ReleaseFast**
