From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.13.1 -> 5.14.3
Date: Mon, 12 May 2025 21:12:09 +0000
Message-ID: <405944.rc2085511281@nixpkgs.nixlore.dev>
In-Reply-To: <405944.patch.8690847e1c0e@nixpkgs.nixlore.dev>
References: <405944@nixpkgs.nixlore.dev> <405944.patch.8690847e1c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405944#discussion_r2085511281
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdlib/package.nix b/pkgs/by-name/td/tdlib/package.nix
> @@ -85,6 +92,10 @@ stdenv.mkDerivation {
>      ''
>      + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
>        sed -i "/vptr/d" test/CMakeLists.txt
> +    ''
> +    + lib.optionalString tde2eOnly ''
> +      substituteInPlace CMakeLists.txt \
> +        --replace-fail 'NAMESPACE tde2e::' 'NAMESPACE Td::'
>      '';

Shouldn't this be handled upstream?
