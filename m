From: "Harbiinger" <Harbiinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankama-launcher: init at 3.12.24
Date: Thu, 19 Sep 2024 12:58:56 +0000
Message-ID: <337438.rc1766789259@nixpkgs.nixlore.dev>
In-Reply-To: <337438.rc1765790765@nixpkgs.nixlore.dev>
References: <337438@nixpkgs.nixlore.dev> <337438.rc1765790765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337438#discussion_r1766789259
X-GitHub-Login: Harbiinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  inherit name src;
> +  extraPkgs = pkgs: [ pkgs.wine ];
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/zaap.desktop $out/share/applications/ankama-launcher.desktop
> +    sed -i 's/.*Exec.*/Exec=ankama-launcher/' $out/share/applications/ankama-launcher.desktop
> +    install -m 444 -D ${appimageContents}/zaap.png $out/share/icons/hicolor/256x256/apps/zaap.png
> +  '';

It is not necessary but I prefer to have a desktop file to launch it
