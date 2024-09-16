From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Mon, 16 Sep 2024 12:54:22 +0000
Message-ID: <338794.rc1761093989@nixpkgs.nixlore.dev>
In-Reply-To: <338794.rc1753216901@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.rc1753216901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1761093989
X-GitHub-Login: raboof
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

Possibly, though I'm not sure how much that would improve, as the builds are 'internally' parallel already, so hopefully would saturate the available resources. I'd be kinda nice to be able to encode the dependencies between sub projects in that makefile, but also one more thing to maintain.
