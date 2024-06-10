From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Mon, 10 Jun 2024 10:18:23 +0000
Message-ID: <318047.rc1633009030@nixpkgs.nixlore.dev>
In-Reply-To: <318047.rc1632910389@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.rc1632910389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1633009030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/julius/default.nix b/pkgs/games/julius/default.nix
> @@ -18,16 +25,37 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  buildInputs = [
> +    SDL2
> +    SDL2_mixer
> +    libpng
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk_11_0.frameworks.Cocoa

or just ``apple_sdk_11_0.callPackage``
