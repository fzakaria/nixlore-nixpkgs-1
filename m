From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: init at 0.0.6
Date: Thu, 19 Dec 2024 20:28:15 +0000
Message-ID: <365464.rc1893100629@nixpkgs.nixlore.dev>
In-Reply-To: <365464.patch.5d580a39ed79@nixpkgs.nixlore.dev>
References: <365464@nixpkgs.nixlore.dev> <365464.patch.5d580a39ed79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365464#discussion_r1893100629
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    runHook postBuild
> +  '';
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp ./openterfaceQT $out/bin/
> +    mkdir -p $out/share/pixmaps
> +    cp ../images/icon_256.png $out/share/pixmaps/icon.png

Generic names like icon are, IMO, usually a bad idea because they might get all glommed into a single "share" directory. Consider openterfaceQT.png, or similar.
