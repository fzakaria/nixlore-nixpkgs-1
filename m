From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Mon, 16 Sep 2024 09:13:09 +0000
Message-ID: <341856.rc1760793981@nixpkgs.nixlore.dev>
In-Reply-To: <341856.rc1760071153@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.rc1760071153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760793981
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  libXi,
> +  libXrandr,
> +  libICE,
> +  libSM,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation rec {

Yea you are right @orivej that using a function instead of `rec` might not speed eval time in this case. However, there is I think a consensus that avoiding `rec` is recommended:

https://nix.dev/guides/best-practices#recursive-attribute-set-rec
