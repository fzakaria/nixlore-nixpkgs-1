From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-sk: init at 5.0
Date: Fri, 21 Feb 2025 00:43:03 +0000
Message-ID: <371555.rc1964568092@nixpkgs.nixlore.dev>
In-Reply-To: <371555.patch.29f825fedcdd@nixpkgs.nixlore.dev>
References: <371555@nixpkgs.nixlore.dev> <371555.patch.29f825fedcdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371555#discussion_r1964568092
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eid-sk/package.nix b/pkgs/by-name/ei/eid-sk/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/eid-klient-mw.desktop $out/share/applications/${pname}.desktop
> +    install -m 444 -D ${appimageContents}/sk_logo.svg $out/share/icons/hicolor/512x512/apps/sk_logo.svg
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace "Exec=AppRun --no-sandbox %U" "Exec=$out/bin/eID_Client"
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times and is poor practice
