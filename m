From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-clipman: init at 0.2.3
Date: Fri, 19 Jul 2024 10:59:23 +0000
Message-ID: <326392.rc1684210306@nixpkgs.nixlore.dev>
In-Reply-To: <326392.patch.f2d6afbb9265@nixpkgs.nixlore.dev>
References: <326392@nixpkgs.nixlore.dev> <326392.patch.f2d6afbb9265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326392#discussion_r1684210306
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-clipman/package.nix b/pkgs/by-name/nw/nwg-clipman/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    wl-clipboard
> +    cliphist
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/{applications,pixmaps}
> +    cp $src/nwg-clipman.desktop $out/share/applications/
> +    cp $src/nwg-clipman.svg $out/share/pixmaps/

```suggestion
    install -Dm644 nwg-clipman.desktop -t $out/share/applications/
    install -Dm644 nwg-clipman.svg -t $out/share/pixmaps/
```
