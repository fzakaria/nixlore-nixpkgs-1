From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 09:58:50 +0000
Message-ID: <368404.rc1898408797@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898402912@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898402912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898408797
X-GitHub-Login: getchoo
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

I think this would be something best left to a follow up PR that exposes more build options in general (like the rendering backend, font backend, etc.). I like it though ;)
