From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Sat, 16 Aug 2025 16:19:42 +0000
Message-ID: <387158.rc2280494531@nixpkgs.nixlore.dev>
In-Reply-To: <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2280494531
X-GitHub-Login: SuperSandro2000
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

The placement of those files is very unusual. libraries should be under $out/lib and other files probably in $out/share/freac
