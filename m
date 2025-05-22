From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasthenry: fix build with gcc 14
Date: Thu, 22 May 2025 07:36:40 +0000
Message-ID: <409573.rc2101860145@nixpkgs.nixlore.dev>
In-Reply-To: <409573.rc2101400275@nixpkgs.nixlore.dev>
References: <409573@nixpkgs.nixlore.dev> <409573.rc2101400275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409573#discussion_r2101860145
X-GitHub-Login: fedeinthemix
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

the extra layer in `share/doc` and `share/examples` were introduced to avoid collisions as mentioned by @TomaSajt
