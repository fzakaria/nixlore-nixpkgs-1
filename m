From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Sat, 16 Aug 2025 16:39:32 +0000
Message-ID: <387158.rc2280500235@nixpkgs.nixlore.dev>
In-Reply-To: <387158.rc2280494531@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.rc2280494531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2280500235
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -3,37 +3,198 @@
> [...]
> +    # Copy other dependencies
> +    install -Dm 444 ${lib.getLib libcdio}/lib/libcdio.so.19        $out
> +    install -Dm 444 ${libcdio-paranoia}/lib/libcdio_cdda.so.2      $out
> +    install -Dm 444 ${libcdio-paranoia}/lib/libcdio_paranoia.so.2  $out
> +    install -Dm 444 ${lib.getLib curl}/lib/libcurl.so.4            $out
> +
> +    install -Dm 444 ${lib.getLib openssl}/lib/libcrypto.so*        $out
> +    install -Dm 444 ${lib.getLib openssl}/lib/libssl.so*           $out

Yes, this is the way the upstream package owner does things and something @bendi-github and I are trying to resolve.

Please see my comments in `package.nix` on how the upstream builds for Linux.
