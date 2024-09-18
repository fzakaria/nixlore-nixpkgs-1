From: "FilipeS0usa" <FilipeS0usa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankama-launcher: init at 3.12.24
Date: Wed, 18 Sep 2024 22:10:57 +0000
Message-ID: <337438.rc1765790765@nixpkgs.nixlore.dev>
In-Reply-To: <337438.patch.1f3aeb467dbe@nixpkgs.nixlore.dev>
References: <337438@nixpkgs.nixlore.dev> <337438.patch.1f3aeb467dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337438#discussion_r1765790765
X-GitHub-Login: FilipeS0usa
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

You don't need this extraInstallCommands
```suggestion
```
