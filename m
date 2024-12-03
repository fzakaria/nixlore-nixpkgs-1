From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyfetch: include pciutils as a dependency
Date: Tue, 03 Dec 2024 11:29:54 +0000
Message-ID: <361261.rc1867549831@nixpkgs.nixlore.dev>
In-Reply-To: <361261.patch.143952b7d307@nixpkgs.nixlore.dev>
References: <361261@nixpkgs.nixlore.dev> <361261.patch.143952b7d307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361261#discussion_r1867549831
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -23,6 +24,13 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  makeWrapperArgs = [
> +    "--prefix"
> +    "PATH"
> +    ":"
> +    (lib.makeBinPath [ pciutils ])
> +  ];
> +

Will this wrap `neowofetch`? `neowofetch` is also expected to use as a standalone script I suppose.
