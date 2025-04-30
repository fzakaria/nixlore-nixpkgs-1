From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codec2: fix pkg-config file, split outputs
Date: Wed, 30 Apr 2025 17:14:57 +0000
Message-ID: <403036.rc2069135329@nixpkgs.nixlore.dev>
In-Reply-To: <403036.patch.32f80f808c30@nixpkgs.nixlore.dev>
References: <403036@nixpkgs.nixlore.dev> <403036.patch.32f80f808c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403036#discussion_r2069135329
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codec2/package.nix b/pkgs/by-name/co/codec2/package.nix
> @@ -56,6 +76,11 @@ stdenv.mkDerivation rec {
>        "-DLPCNET=ON"
>      ];
>  
> +  passthru.tests.pkg-config = testers.hasPkgConfigModules {
> +    package = finalAttrs.finalPackage;
> +    moduleNames = [ "codec2" ];
> +  };

This can be simplified with
```suggestion
  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
```
