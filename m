From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyfetch: include pciutils as a dependency
Date: Tue, 03 Dec 2024 11:56:39 +0000
Message-ID: <361261.rc1867586941@nixpkgs.nixlore.dev>
In-Reply-To: <361261.rc1867549831@nixpkgs.nixlore.dev>
References: <361261@nixpkgs.nixlore.dev> <361261.rc1867549831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361261#discussion_r1867586941
X-GitHub-Login: isabelroses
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

Good point, it won't.
