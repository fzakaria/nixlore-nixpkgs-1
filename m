From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 21 May 2025 20:28:08 +0000
Message-ID: <390150.rc2101106659@nixpkgs.nixlore.dev>
In-Reply-To: <390150.rc2101044304@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.rc2101044304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r2101106659
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
> @@ -54,25 +55,54 @@ stdenv.mkDerivation rec {
> [...]
> +    writableTmpDirAsHomeHook
>    ];
>  
>    postFixup = ''
>      grep -rlF INTERFACE_INCLUDE_DIRECTORIES "$dev/lib/cmake/Poco" | while read -r f; do
>        substituteInPlace "$f" \
> -        --replace "$"'{_IMPORT_PREFIX}/include' ""
> +        --replace-quiet "$"'{_IMPORT_PREFIX}/include' ""

Sadly the original commit the added this, doesn't really say what and why this is necessary, so I'm kind of lost as to what this is doing and why it is necessary.
