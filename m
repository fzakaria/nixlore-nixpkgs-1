From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Sun, 11 Feb 2024 13:42:06 +0000
Message-ID: <285660.rc1485597456@nixpkgs.nixlore.dev>
In-Reply-To: <285660.patch.c3c09a31e6fb@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.patch.c3c09a31e6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1485597456
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    rm -r $out/bin/doc
> +    rm -r $out/bin/lib
> +    rm -r $out/bin/platforms
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    sed -i 's#/usr/lib/pentablet#/var/lib/pentablet#g' $out/bin/PenTablet

prefer the substitute* functions over `sed`
