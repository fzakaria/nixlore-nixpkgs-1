From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkboot: init
Date: Sat, 20 Apr 2024 19:04:42 +0000
Message-ID: <303370.rc1573374025@nixpkgs.nixlore.dev>
In-Reply-To: <303370.rc1573366451@nixpkgs.nixlore.dev>
References: <303370@nixpkgs.nixlore.dev> <303370.rc1573366451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303370#discussion_r1573374025
X-GitHub-Login: MatthewCroughan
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

@flokli I've added a check. There are none that fail on specific machines, it's just that given a revision of the repository, not all outputs will compile, which is valuable to keep track of over time.
