From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Mon, 01 Jan 2024 20:59:18 +0000
Message-ID: <278108.rc1439084187@nixpkgs.nixlore.dev>
In-Reply-To: <278108.rc1439067046@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.rc1439067046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1439084187
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/lunacy.desktop \
> +      --replace "Exec=/opt/icons8/lunacy/Lunacy" "Exec=lunacy" \
> +      --replace "Icon=/opt/icons8/lunacy/Assets/LunacyLogo.png" "Icon=lunacy"
> +  '';

@GetPsyched , although in general it's good to use `makeDesktopItem`, I think we shouldn't use it if there is already a desktop file in the upstream repository. This is because generally desktop files can contain a lot of localized names; although the `lunacy` one does not contain that many items, it defines a mime type and a `StartupWMClass`.

I don't think we should duplicate those fields, instead just fix the icon so that it does not have hard-coded paths.
