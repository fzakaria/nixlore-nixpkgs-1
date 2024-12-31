From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsdgames: fix build
Date: Tue, 31 Dec 2024 18:02:53 +0000
Message-ID: <369352.rc1900218575@nixpkgs.nixlore.dev>
In-Reply-To: <369352.patch.2cb7521505cb@nixpkgs.nixlore.dev>
References: <369352@nixpkgs.nixlore.dev> <369352.patch.2cb7521505cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369352#discussion_r1900218575
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsdgames/package.nix b/pkgs/by-name/bs/bsdgames/package.nix
> @@ -27,13 +28,44 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "http://svn.exactcode.de/t2/trunk/package/games/bsd-games/postfix-bsd.patch";
> +      hash = "sha256-Noqq+FpSJb3heejGGHyLYYkHB3fC4qCv/p1XMfEGdx8=";
>      })
>    ];
>  
> +  env = {
> +    NIX_CFLAGS_COMPILE = toString [
> +      "-Wno-error=implicit-function-declaration"

Arch simply drops the `sigpause` call which seems to work fine and cleaner (given the context of the call).

(This is the only change absolutely necessary to fix the build)
