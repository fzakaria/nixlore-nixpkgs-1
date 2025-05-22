From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasthenry: fix build with gcc 14
Date: Thu, 22 May 2025 00:33:23 +0000
Message-ID: <409573.rc2101400275@nixpkgs.nixlore.dev>
In-Reply-To: <409573.patch.afc5cef25629@nixpkgs.nixlore.dev>
References: <409573@nixpkgs.nixlore.dev> <409573.patch.afc5cef25629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409573#discussion_r2101400275
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasthenry/package.nix b/pkgs/by-name/fa/fasthenry/package.nix
> @@ -17,53 +17,42 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/share/doc/${pname}-${version}
> -    cp -r doc/* $out/share/doc/${pname}-${version}
> -    mkdir -p $out/share/${pname}-${version}/examples
> -    cp -r examples/* $out/share/${pname}-${version}/examples
> +    mkdir -p $out/share/doc/
> +    cp -r doc/* $out/share/doc/
> +    mkdir -p $out/share/examples
> +    cp -r examples/* $out/share/examples

I *think* it's preferred to have an extra layer in `share/doc/` so that there are no file collisions in case the share directories were to be merged together with other packages.
In this case, I think `share/doc/fasthenry/` would be fine.

I guess `share/examples/` has an even higher chance of collision than docs...

Though, I don't know the exact policy about this... so, do whatever you think is better.
