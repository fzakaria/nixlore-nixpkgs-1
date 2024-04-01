From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iscc: init at 6.2.2
Date: Mon, 01 Apr 2024 18:11:10 +0000
Message-ID: <300740.rc1546664023@nixpkgs.nixlore.dev>
In-Reply-To: <300740.patch.69051936b2c1@nixpkgs.nixlore.dev>
References: <300740@nixpkgs.nixlore.dev> <300740.patch.69051936b2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300740#discussion_r1546664023
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    innoextract
> +    wineWow64Packages.stable
> +  ];
> +  unpackPhase = ''
> +    innoextract $src
> +  '';
> +  dontBuild = true;
> +  installPhase = ''

Same here: missing `runHook preInstall` (and `runHook postInstall` at the end).
