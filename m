From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-black-colors: init at 0-unstable-2020-12-17
Date: Fri, 09 Feb 2024 19:14:24 +0000
Message-ID: <284580.rc1484710536@nixpkgs.nixlore.dev>
In-Reply-To: <284580.rc1484669105@nixpkgs.nixlore.dev>
References: <284580@nixpkgs.nixlore.dev> <284580.rc1484669105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284580#discussion_r1484710536
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/icons
> +    ${if colorVariants != [] then ''
> +      name= cp -r \
> +        ${lib.optionalString (colorVariants != []) toString colorVariants} \
> +        $out/share/icons/

@h7x4 fixed as requested.
