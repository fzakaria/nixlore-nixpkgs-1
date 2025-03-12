From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratman: 0.4.0 -> 0.7.0
Date: Wed, 12 Mar 2025 08:35:26 +0000
Message-ID: <389084.rc1990948950@nixpkgs.nixlore.dev>
In-Reply-To: <389084.patch.5e1e40d2ef41@nixpkgs.nixlore.dev>
References: <389084@nixpkgs.nixlore.dev> <389084.patch.5e1e40d2ef41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389084#discussion_r1990948950
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratman/package.nix b/pkgs/by-name/ra/ratman/package.nix
> @@ -1,79 +1,73 @@
> [...]
>      ];
>  
> -    installPhase = ''
> -      cp -R . $out
> +    npmBuildScript = "build";
>  
> -      mv $out/dist $dist
> +    installPhase = ''

Is it necessary to have multiple outputs here, if $out contains nothing but a symlink to $dist?
