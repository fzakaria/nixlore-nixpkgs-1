From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Wed, 21 Feb 2024 09:27:31 +0000
Message-ID: <289934.rc1497170464@nixpkgs.nixlore.dev>
In-Reply-To: <289934.patch.41f9a37ee4b3@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.patch.41f9a37ee4b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1497170464
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "static"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/share/scrutiny
> +    cp $GOPATH/bin/scrutiny $out/bin/scrutiny
> +    cp -r ${frontend}/* $out/share/scrutiny

We could move the installation of the frontend into `postInstall`, so we don't have to overwrite the builders installPhase?
