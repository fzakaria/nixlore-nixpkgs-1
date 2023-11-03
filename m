From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Fri, 03 Nov 2023 01:08:24 +0000
Message-ID: <261150.rc1380954253@nixpkgs.nixlore.dev>
In-Reply-To: <261150.rc1372422884@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev> <261150.rc1372422884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#discussion_r1380954253
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -63,6 +72,16 @@ stdenv.mkDerivation {
> [...]
> +    ln -s "$out/lib/libfive.so" "$out/${python.sitePackages}/libfive/src/libfive.so"
> +    mkdir -p "$out/${python.sitePackages}/libfive/stdlib"
> +    ln -s "$out/lib/libfive-stdlib.so" "$out/${python.sitePackages}/libfive/stdlib/libfive-stdlib.so"
> +
> +    # Create links so Studio can find the bindings.
> +    mkdir -p "$out/libfive/bind"
> +    ln -s "$out/${python.sitePackages}" "$out/libfive/bind/python"
>    '';

Done.
