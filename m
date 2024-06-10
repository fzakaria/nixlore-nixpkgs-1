From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] application-title-bar: init at 0.6.2
Date: Mon, 10 Jun 2024 16:14:09 +0000
Message-ID: <318103.rc1633509738@nixpkgs.nixlore.dev>
In-Reply-To: <318103.rc1632980863@nixpkgs.nixlore.dev>
References: <318103@nixpkgs.nixlore.dev> <318103.rc1632980863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318103#discussion_r1633509738
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/application-title-bar/package.nix b/pkgs/by-name/ap/application-title-bar/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share/plasma/plasmoids/com.github.antroids.application-title-bar}
> +    cp -r $src/package/* $out/share/plasma/plasmoids/com.github.antroids.application-title-bar
> +    ln -s ${kdePackages.kconfig}/bin/{kwriteconfig6,kreadconfig6} $out/bin
> +    ln -s ${kdePackages.qttools}/bin/qdbus $out/bin

> qttools should also be part of plasma already

Yeah it is, didn't notice before
