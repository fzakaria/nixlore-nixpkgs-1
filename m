From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Fri, 22 Mar 2024 14:21:54 +0000
Message-ID: <298048.rc1535669157@nixpkgs.nixlore.dev>
In-Reply-To: <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1535669157
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ./configure --enable-all
> +  '';
> +  buildPhase = ''
> +    make -j $(nproc)
> +  '';
> +  installPhase = ''
> +    cp -R bin/. $out
> +  '';

The `/.` can be left out.

If the `bin` subdir shall be kept:
```suggestion
  installPhase = ''
    mkdir $out
    cp -R bin $out/
  '';
```
