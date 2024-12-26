From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clazy: fix darwin builds
Date: Thu, 26 Dec 2024 16:44:20 +0000
Message-ID: <366479.rc1898014371@nixpkgs.nixlore.dev>
In-Reply-To: <366479.patch.62492d508971@nixpkgs.nixlore.dev>
References: <366479@nixpkgs.nixlore.dev> <366479.patch.62492d508971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366479#discussion_r1898014371
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
> @@ -28,6 +28,11 @@ stdenv.mkDerivation rec {
>      makeWrapper
>    ];
>  
> +  postPatch = ''
> +    # clazy expects brew readlink on macOS, but we have the GNU version
> +    substituteInPlace CMakeLists.txt --replace-fail greadlink readlink

Maybe this should refer to `coreutils` as well

```suggestion
    substituteInPlace CMakeLists.txt --replace-fail greadlink ${coreutils}/bin/readlink
```
