From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Wed, 18 Oct 2023 22:52:52 +0000
Message-ID: <261150.rc1364659568@nixpkgs.nixlore.dev>
In-Reply-To: <261150.rc1364624823@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev> <261150.rc1364624823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#discussion_r1364659568
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -65,6 +70,18 @@ stdenv.mkDerivation {
> [...]
> +    mkdir -p "$out/lib/python/libfive/stdlib"
> +    ln -s "$out/lib/libfive-stdlib.so" "$out/lib/python/libfive/stdlib/libfive-stdlib.so"
> +
> +    # Create links so studio is happy.
> +    mkdir -p "$out/libfive/bind"
> +    ln -s "$out/lib/python" "$out/libfive/bind/python"
> +  '';
> +

This is by far the most confusing part of this to me - libfive does some really strange things when sourcing the libraries. I'm not sure if the path constructed [here](https://github.com/libfive/libfive/blob/master/libfive/bind/python/libfive/ffi.py#L49) for the bindings can be easily circumvented. It does appear that there is an option to utilize an environment variable, should that be the preferred approach? Or should this get symlinked to this subdirectory the python bindings are in? The libfive-studio application also does some strange [sourcing](https://github.com/libfive/libfive/blob/master/studio/src/python/interpreter.cpp#L209) when trying to find the bindings, which is why the symlinks for studio exist. Honestly I'd be happy if there was a simple way for Nix to handle this, but I don't understand python packaging well enough to know the correct approach here.
