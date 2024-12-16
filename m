From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Mon, 16 Dec 2024 23:49:44 +0000
Message-ID: <364975.rc1887718155@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1887718155
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      export DYLD_LIBRARY_PATH=/usr/lib
> +    ''}
> +    cacheDir=$(mktemp -d)
> +    zig build --global-cache-dir $cacheDir
> +  '';
> +  installPhase = "install -D zig-out/bin/ansi -t $out/bin";
> +  meta = {
> +    description = "A quick reference guide for ANSI escape codes";

Avoid leading articles (see pkgs/README.md)
```suggestion
    description = "Quick reference guide for ANSI escape codes";
```
