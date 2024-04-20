From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkboot: init
Date: Sat, 20 Apr 2024 18:48:47 +0000
Message-ID: <303370.rc1573369963@nixpkgs.nixlore.dev>
In-Reply-To: <303370.rc1573366451@nixpkgs.nixlore.dev>
References: <303370@nixpkgs.nixlore.dev> <303370.rc1573366451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303370#discussion_r1573369963
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkboot/package.nix b/pkgs/by-name/rk/rkboot/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      # x86_64 only. Though we use box64 to emulate if building on aarch64-linux
> +      ${lib.optionalString stdenv.isAarch64 "${lib.getExe box64}"} ./tools/boot_merger "$i" || true
> +    done
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv rkboot $out/bin

No matter what, the derivation should not succeed if there's zero files produced.

Can you add a check for that, or explicitly skip the ones failing on your machine?
