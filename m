From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-podcasts: de-vendor Cargo.lock
Date: Sat, 13 Jan 2024 03:10:23 +0000
Message-ID: <280636.rc1451131094@nixpkgs.nixlore.dev>
In-Reply-To: <280636.rc1451121095@nixpkgs.nixlore.dev>
References: <280636@nixpkgs.nixlore.dev> <280636.rc1451121095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280636#discussion_r1451131094
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gnome-podcasts/default.nix b/pkgs/applications/audio/gnome-podcasts/default.nix
> @@ -32,8 +32,9 @@ stdenv.mkDerivation rec {
>      hash = "sha256-LPwCYgAFgUMFQZ0i4ldiuGYGMMWcMqYct3/o7eTIhmU=";
>    };
>  
> -  cargoDeps = rustPlatform.importCargoLock {
> -    lockFile = ./Cargo.lock;
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;

done
