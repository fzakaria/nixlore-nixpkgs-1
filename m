From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trippy: generate shell completions
Date: Sat, 02 Nov 2024 19:10:13 +0000
Message-ID: <353196.rc1826691515@nixpkgs.nixlore.dev>
In-Reply-To: <353196.patch.b8afe11d8367@nixpkgs.nixlore.dev>
References: <353196@nixpkgs.nixlore.dev> <353196.patch.b8afe11d8367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353196#discussion_r1826691515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/trippy/default.nix b/pkgs/tools/networking/trippy/default.nix
> @@ -14,8 +16,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    cargoHash = "sha256-h1NQQFjtlpQuyTz7AHuAPUe1GxR0Q2yKzow8XB9375U=";
>  
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    local INSTALL="$out/bin/trip"

Please just inline the path
