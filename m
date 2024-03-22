From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Fri, 22 Mar 2024 13:55:11 +0000
Message-ID: <298048.rc1535626361@nixpkgs.nixlore.dev>
In-Reply-To: <298048@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1535626361
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/default.nix b/pkgs/by-name/li/limine/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  configurePhase = ''
> +    ./configure --enable-all
> +  '';
> +  buildPhase = ''
> +    make -j $(nproc)
> +  '';
> +  installPhase = ''
> +    cp -R bin/. $out

We should use `destdir=xyz make install`

see https://github.com/limine-bootloader/limine/pull/340#discussion_r1535607767
