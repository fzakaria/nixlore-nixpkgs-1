From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slushload: init at 3
Date: Sun, 20 Jul 2025 19:35:08 +0000
Message-ID: <425229.rc2217930815@nixpkgs.nixlore.dev>
In-Reply-To: <425229.rc2217900579@nixpkgs.nixlore.dev>
References: <425229@nixpkgs.nixlore.dev> <425229.rc2217900579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425229#discussion_r2217930815
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slushload/package.nix b/pkgs/by-name/sl/slushload/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share}
> +    makeWrapper ${wineWowPackages.stagingFull}/bin/wine $out/bin/slushload \

turns out `base` has this too, so I'm using that now, thanks for pointing it out.
