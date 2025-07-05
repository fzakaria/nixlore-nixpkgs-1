From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmath: init at 1.10.15
Date: Sat, 05 Jul 2025 21:09:08 +0000
Message-ID: <417018.rc2187740856@nixpkgs.nixlore.dev>
In-Reply-To: <417018.patch.b5586570626e@nixpkgs.nixlore.dev>
References: <417018@nixpkgs.nixlore.dev> <417018.patch.b5586570626e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417018#discussion_r2187740856
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmath/package.nix b/pkgs/by-name/lm/lmath/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    install -Dm 444 ${appimageContents}/lmath.png $out/share/icons/hicolor/512x512/apps/lmath.png
> +
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "--skip-updated-bundle-check"
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
> +  '';

don't use pname like this. it breaks overrides and is generally just poor practice.
