From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 19:57:19 +0000
Message-ID: <368404.rc1898693036@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898402912@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898402912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898693036
X-GitHub-Login: jcollie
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

_Both_ ReleaseSafe and Debug builds are very very slow due to additional runtime checks. The only people that should be using it are people developing Ghostty and those people should have a local development environment set up in a git checkout (Ghostty upstream includes a flake.nix with a devshell). In addition, if you're experimenting with non-default backends and the like you should also be building from a git checkout. This package is intended for general users and giving them footguns is just going to cause unnecessary pain.
