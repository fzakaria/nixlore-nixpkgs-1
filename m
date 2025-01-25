From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rastertoezpl: init at 1.1.12
Date: Sat, 25 Jan 2025 08:41:18 +0000
Message-ID: <376411.rc1929503861@nixpkgs.nixlore.dev>
In-Reply-To: <376411.patch.d65ff67488a7@nixpkgs.nixlore.dev>
References: <376411@nixpkgs.nixlore.dev> <376411.patch.d65ff67488a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376411#discussion_r1929503861
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rastertoezpl/package.nix b/pkgs/by-name/ra/rastertoezpl/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  configureFlags = [
> +    "--datarootdir=${placeholder "out"}/share"
> +    "PPDDIR=${placeholder "out"}/share/cups/model"
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/cups/filter
> +    ln -s $out/libexec/rastertoezpl/rastertoezpl $out/lib/cups/filter/rastertoezpl

To save some storage space, it would be worthwhile to gzip the ppd files, e.g. with `gzip -9n ${placeholder "out"}/share/cups/model/godex/*.ppd` in `postInstall`.  This reduces the package size from 21 MiB to 4 MiB on my machine.
