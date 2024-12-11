From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Wed, 11 Dec 2024 12:38:54 +0000
Message-ID: <351933.rc1880125978@nixpkgs.nixlore.dev>
In-Reply-To: <351933.rc1876772829@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.rc1876772829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1880125978
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv build/install/source/{lib,user-dictionaries} $out
> +
> +    makeWrapper ${lib.getExe jdk} $out/bin/marytts-server \
> +      --add-flags "-cp \"/var/lib/marytts/lib/*:$out/lib/*\" -Dmary.base=/var/lib/marytts" \

Good idea
