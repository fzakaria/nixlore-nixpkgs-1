From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libftdi: Rework udev rules and init module
Date: Thu, 20 Feb 2025 06:48:56 +0000
Message-ID: <383534.rc1962949230@nixpkgs.nixlore.dev>
In-Reply-To: <383534.patch.cc4296617020@nixpkgs.nixlore.dev>
References: <383534@nixpkgs.nixlore.dev> <383534.patch.cc4296617020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383534#discussion_r1962949230
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
> @@ -73,8 +73,10 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall =
>      ''
> -      mkdir -p "$out/etc/udev/rules.d/"
> -      cp ../packages/99-libftdi.rules "$out/etc/udev/rules.d/"
> +      install -Dm644 ../packages/99-libftdi.rules "$out/etc/udev/rules.d/99-libftdi.rules"
> +
> +      substituteInPlace $out/etc/udev/rules.d/99-libftdi.rules \
> +        --replace 'GROUP="plugdev"' 'GROUP="ftdi"'

Please use --replace-fail, so that we catch failures in the future.
