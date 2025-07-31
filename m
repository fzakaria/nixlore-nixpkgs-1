From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Thu, 31 Jul 2025 22:23:57 +0000
Message-ID: <387158.rc2246500792@nixpkgs.nixlore.dev>
In-Reply-To: <387158.rc2246454370@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.rc2246454370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2246500792
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -2,38 +2,206 @@
> [...]
> +    install -Dm 444 ${libcdio-paranoia}/lib/libcdio_paranoia.so.2  $out
> +    install -Dm 444 ${lib.getLib curl}/lib/libcurl.so.4            $out
> +
> +    install -Dm 444 ${lib.getLib openssl}/lib/libcrypto.so*        $out
> +    install -Dm 444 ${lib.getLib openssl}/lib/libssl.so*           $out
> +  '';
> +
>    meta = with lib; {

Noted. I think that was a missed refactor. I will amend. :smile:
