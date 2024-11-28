From: "teczito" <teczito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2000-cgt: init at 22.6.1.LTS
Date: Thu, 28 Nov 2024 06:51:19 +0000
Message-ID: <359673.rc1861602281@nixpkgs.nixlore.dev>
In-Reply-To: <359673.rc1861276303@nixpkgs.nixlore.dev>
References: <359673@nixpkgs.nixlore.dev> <359673.rc1861276303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359673#discussion_r1861602281
X-GitHub-Login: teczito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c2/c2000-cgt/package.nix b/pkgs/by-name/c2/c2000-cgt/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out/install/
> +      cp -a $src $out/install/installer.bin
> +
> +      chmod +x $out/install/installer.bin
> +      ${fhs}/bin/fhs-shell -c '$out/install/installer.bin --mode unattended --prefix /build/ti'

I coudn't use `$out` as prefix, but I moved the installer outside the output.
