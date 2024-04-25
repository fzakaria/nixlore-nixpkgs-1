From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ringracers: init at 2.3
Date: Thu, 25 Apr 2024 17:01:37 +0000
Message-ID: <306820.rc1579840481@nixpkgs.nixlore.dev>
In-Reply-To: <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
References: <306820@nixpkgs.nixlore.dev> <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306820#discussion_r1579840481
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 ../srb2.png $out/share/pixmaps/ringracers.png
> +    install -Dm644 ../srb2.png $out/share/icons/ringracers.png

Is there any reason why the icon is copied to 2 places?

`pixmaps` is fine for the `.desktop` file, but the `icons` directory usually has some extra nesting when used for `.desktop` files (e.g. `icons/hicolor/48x48/apps/foo.png`)
