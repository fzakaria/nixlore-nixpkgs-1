From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: 5.5.2 -> 5.6.0
Date: Wed, 03 Jan 2024 15:39:20 +0000
Message-ID: <272073.rc1440596204@nixpkgs.nixlore.dev>
In-Reply-To: <272073.rc1439455703@nixpkgs.nixlore.dev>
References: <272073@nixpkgs.nixlore.dev> <272073.rc1439455703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272073#discussion_r1440596204
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndi/default.nix b/pkgs/development/libraries/ndi/default.nix
> @@ -35,20 +40,20 @@ stdenv.mkDerivation rec {
> [...]
> +    mv bin/${ndiPlatform} $out/bin
>      for i in $out/bin/*; do
> +      if [ -L "$i" ]; then continue; fi
>        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$i"
>      done
>      patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" $out/bin/ndi-record
> -    mv lib/x86_64-linux-gnu $out/lib
> +    mv lib/${ndiPlatform} $out/lib

No, otherwise you'd ship binaries for foreign architectures that wouldn't be used.
