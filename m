From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove references to deprecated `darwin.Libsystem` stub
Date: Mon, 21 Apr 2025 06:21:27 +0000
Message-ID: <400424.rc2052012431@nixpkgs.nixlore.dev>
In-Reply-To: <400424.patch.afcf1c942e0b@nixpkgs.nixlore.dev>
References: <400424@nixpkgs.nixlore.dev> <400424.patch.afcf1c942e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400424#discussion_r2052012431
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
> @@ -62,16 +61,10 @@ stdenv.mkDerivation {
> [...]
> -      sed -i '/^PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
> -      echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
> -    ''
> -    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      # Locate standard headers like <unistd.h>
> -      substituteInPlace base/runtime/config/gen-posix-names.sh \
> -        --replace "\$SDK_PATH/usr" "${Libsystem}"
> -    '';

This substitution is definitely necessary on MacOS, are you able to replace `Libsystem` with `darwin.Libsystem` or whatever the non-deprecated value is?
