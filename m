From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blendfarm: init at 1.1.6; nixos/blendfarm: init
Date: Thu, 09 May 2024 22:29:49 +0000
Message-ID: <306516.rc1596057083@nixpkgs.nixlore.dev>
In-Reply-To: <306516.r2048928752@nixpkgs.nixlore.dev>
References: <306516@nixpkgs.nixlore.dev> <306516.r2048928752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306516#discussion_r1596057083
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blenderfarm/package.nix b/pkgs/by-name/bl/blenderfarm/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    xz
> +  ];
> +  makeWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${libPath}" ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p $out/bin
> +    cp -v ${blenderfarm-nix}/bin/blenderfarm-nix $out/bin
> +    substituteInPlace $out/bin/blenderfarm-nix --replace-fail "@blenderfarm@" "$out"

I *think* you can write this as `--subst-var blenderfarm out`...?
