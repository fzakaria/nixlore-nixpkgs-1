From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Wed, 13 Mar 2024 15:42:33 +0000
Message-ID: <295600.rc1523507838@nixpkgs.nixlore.dev>
In-Reply-To: <295600.patch.df4ffc959dda@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.patch.df4ffc959dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1523507838
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    "-DBRIDGE_REVISION=${src.rev}"
> +    "-DBRIDGE_TAG=v${version}"
> +    "-DBRIDGE_BUILD_ENV=dev"
> +    "-DBRIDGE_APP_VERSION=${version}"
> +  ];
> +
> +in
> +stdenv.mkDerivation {

`finalAttrs` would be better than `let`/`rec` here. See https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
