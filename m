From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Tue, 05 Dec 2023 07:31:41 +0000
Message-ID: <268097.rc1414990005@nixpkgs.nixlore.dev>
In-Reply-To: <268097.rc1414895336@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev> <268097.rc1414895336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#discussion_r1414990005
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15820,11 +15825,22 @@ with pkgs;
> [...]
> +    if (pkg.stdenv.cc.cc.isGNU or false && lib.versionAtLeast pkg.stdenv.cc.cc.version "13.0")
> +    then pkg.overrideAttrs(previousAttrs: previousAttrs // {
> +      env = previousAttrs.env or {} // {
> +        NIX_CFLAGS_COMPILE = (previousAttrs.env.NIX_CFLAGS_COMPILE or "") + " -w";
> +      };
> +    })
> +    else pkg;
> +

> and maybe make them `-Wno-error=foo` so they remain in log

https://github.com/NixOS/nixpkgs/pull/268097/commits/8e38850acc3e268dafccab1b526dbf75ac619179
