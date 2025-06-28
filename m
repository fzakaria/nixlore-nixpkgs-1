From: "IsotoxalDev" <IsotoxalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trelby: fix .desktop file and install icon to correct path
Date: Sat, 28 Jun 2025 07:27:17 +0000
Message-ID: <420697.rc2173157261@nixpkgs.nixlore.dev>
In-Reply-To: <420697.rc2173153739@nixpkgs.nixlore.dev>
References: <420697@nixpkgs.nixlore.dev> <420697.rc2173153739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420697#discussion_r2173157261
X-GitHub-Login: IsotoxalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trelby/package.nix b/pkgs/by-name/tr/trelby/package.nix
> @@ -40,6 +40,15 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  postInstall = ''
> +    install -Dm644 trelby/resources/trelby.desktop $out/share/applications/trelby.desktop
> +
> +    install -Dm644 trelby/resources/icon256.png $out/share/icons/hicolor/256x256/apps/trelby.png
> +
> +    substituteInPlace $out/share/applications/trelby.desktop \
> +      --replace "Icon=trelby256" "Icon=trelby"

Thanks!
