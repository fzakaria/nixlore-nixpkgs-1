From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Thu, 22 May 2025 10:59:22 +0000
Message-ID: <407910.rc2102275376@nixpkgs.nixlore.dev>
In-Reply-To: <407910.patch.a67b766d7964@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.patch.a67b766d7964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2102275376
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
> @@ -38,6 +38,11 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace application/F3DConfigFileTools.cxx \
> +      --replace-fail "/usr/share/f3d/configs" "$out/etc/f3d"

$out/share is preferable.
