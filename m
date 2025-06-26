From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serenityos-emoji-font: init at 0-unstable-2025-05-31
Date: Thu, 26 Jun 2025 21:19:33 +0000
Message-ID: <407778.rc2170033140@nixpkgs.nixlore.dev>
In-Reply-To: <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
References: <407778@nixpkgs.nixlore.dev> <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407778#discussion_r2170033140
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serenityos-emoji-font/package.nix b/pkgs/by-name/se/serenityos-emoji-font/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    imageio
> +    nanoemoji
> +    numpy
> +  ];
> +
> +  patches = [
> +    ./patches/pixart2svg-rgba-no-style-imageio-warning-fix.patch
> +  ];

When possible it is preferable to fetch patches instead of vendoring them. [More info](https://github.com/NixOS/nixpkgs/tree/master/pkgs#fetching-patches).
```suggestion
  patches =
    let
      urlFor =
        name:
        "https://raw.githubusercontent.com/linusg/serenityos-emoji-font/11c84f33777a5d5bbe97ef2ffe8b74af7d72d27f/patches/${name}.patch";
    in
    [
      (fetchpatch2 {
        url = urlFor "0001-pixart2svg-rgba";
        extraPrefix = "./pixart2svg/";
        hash = "sha256-G6MAjXu3nlviaICFK7vERAtrpOLb23I1++NHvz/XtXs=";
      })
      (fetchpatch2 {
        url = urlFor "0002-pixart2svg-no-style";
        extraPrefix = "./pixart2svg/";
        hash = "sha256-4Puh00Tuuf7oxxqQQ1yRd9Hy51ZkgnjMJ23aoHuMdE8=";
      })
      (fetchpatch2 {
        url = urlFor "0003-pixart2svg-imageio-deprecation-warning";
        extraPrefix = "./pixart2svg/";
        hash = "sha256-Exm9klFG2cteElHJOoYTLYVOGliR+btqC0q6Xq+q33A=";
      })
    ];
```
