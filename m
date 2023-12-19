From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fstl: 0.9.4 -> 0.10.0
Date: Tue, 19 Dec 2023 06:33:25 +0000
Message-ID: <264257.rc1430977741@nixpkgs.nixlore.dev>
In-Reply-To: <264257.patch.a4cf0ccd5126@nixpkgs.nixlore.dev>
References: <264257@nixpkgs.nixlore.dev> <264257.patch.a4cf0ccd5126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264257#discussion_r1430977741
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fstl/default.nix b/pkgs/applications/graphics/fstl/default.nix
> @@ -1,34 +1,30 @@
> [...]
> -  '';
> -
> -  preBuild = ''
> -    qmake qt/fstl.pro
> -  '';
> +  nativeBuildInputs = [ cmake ];
>  
>    postInstall = lib.optionalString stdenv.isDarwin ''

```suggestion
  installPhase = lib.optionalString stdenv.isDarwin ''
```
