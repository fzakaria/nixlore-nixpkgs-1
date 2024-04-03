From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aircrack-ng: refactor
Date: Wed, 03 Apr 2024 11:54:56 +0000
Message-ID: <301105.rc1549584744@nixpkgs.nixlore.dev>
In-Reply-To: <301105.patch.ad7afa95c63b@nixpkgs.nixlore.dev>
References: <301105@nixpkgs.nixlore.dev> <301105.patch.ad7afa95c63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301105#discussion_r1549584744
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/aircrack-ng/default.nix b/pkgs/tools/networking/aircrack-ng/default.nix
> @@ -1,34 +1,106 @@
> [...]
>  
> -  patchPhase = ''
> +  patchPhase = lib.optionalString stdenv.isLinux ''
>      sed -e 's@/usr/local/bin@'${wirelesstools}@ -i lib/osdep/linux.c
>    '';
>  
> -  postFixup = ''
> +  postFixup = lib.optionalString stdenv.isLinux ''

And this happens after `checkPhase` and before `installCheckPhase`.
