From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Wed, 11 Sep 2024 06:31:53 +0000
Message-ID: <338794.rc1753216901@nixpkgs.nixlore.dev>
In-Reply-To: <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1753216901
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,344 @@
> [...]
> +    ln -s ${icu}/lib linux_64/build
> +    cd ../../..
> +
> +    echo "== UnicodeConverter =="
> +    # requires icu
> +    cd UnicodeConverter
> +    qmake "CONFIG+=debug" -o Makefile UnicodeConverter.pro
> +    make -j$NIX_BUILD_CORES

Can we maybe write a parent makefile that includes the per-component ones, so the actual building can be parallelised more effectively (i.e. only one `make` invocation)?
