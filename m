From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Sun, 21 Apr 2024 15:46:02 +0000
Message-ID: <304603.rc1573835135@nixpkgs.nixlore.dev>
In-Reply-To: <304603.rc1573583564@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev> <304603.rc1573583564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#discussion_r1573835135
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aphorme/package.nix b/pkgs/by-name/ap/aphorme/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "aphorme";
> +  version = "0.1.19";
> +
> +  src = fetchFromGitHub {
> +    owner = "Iaphetes";
> +    repo = "aphorme_launcher";
> +    rev = "v${version}";

It's because the default `callPackage` passes in everything that's under the top-level as well as under `xorg`:

https://github.com/NixOS/nixpkgs/blob/6c0a5bef965318da037febf4114e4dfe52ada460/pkgs/top-level/splice.nix#L137-L140
