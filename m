From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Tue, 19 Mar 2024 17:20:44 +0000
Message-ID: <295432.rc1530792694@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r1946908591@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r1946908591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1530792694
X-GitHub-Login: liff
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

This seems rather excessive. Does every file really need the executable bit?
