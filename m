From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Wed, 20 Mar 2024 20:21:01 +0000
Message-ID: <295432.rc1532800276@nixpkgs.nixlore.dev>
In-Reply-To: <295432.rc1530792694@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.rc1530792694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1532800276
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/$name/
> +    cp -r $src/* $out/$name/
> +    chmod -R 777 $out/$name/

Apparently, `chmod` is not anymore required with `makeWrapper`.
