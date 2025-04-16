From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-isearch: unstable-2022-03-24 -> 2.20220925.4.0a-unstable-2025-03-16
Date: Wed, 16 Apr 2025 08:42:37 +0000
Message-ID: <393952.rc2046414418@nixpkgs.nixlore.dev>
In-Reply-To: <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
References: <393952@nixpkgs.nixlore.dev> <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393952#discussion_r2046414418
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
> @@ -33,11 +35,12 @@ stdenv.mkDerivation {
> [...]
>      "cc=gcc"
>      "LD=g++"
> -    "INSTALL=${placeholder "out"}/bin"
>    ];
>  
>    preBuild = ''
>      cd build
> +    export HOME="$TMPDIR" # wants to write to HOME

You could also add `writableTmpDirAsHomeHook` to nativeBuildInputs instead
