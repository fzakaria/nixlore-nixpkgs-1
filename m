From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Wed, 25 Oct 2023 05:15:30 +0000
Message-ID: <261150.rc1371164294@nixpkgs.nixlore.dev>
In-Reply-To: <261150.rc1364624823@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev> <261150.rc1364624823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#discussion_r1371164294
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

This has been changed, but is still needed.
