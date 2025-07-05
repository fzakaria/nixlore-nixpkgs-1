From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: fix app bundle on darwin
Date: Sat, 05 Jul 2025 09:50:18 +0000
Message-ID: <422657.rc2187029986@nixpkgs.nixlore.dev>
In-Reply-To: <422657.patch.7201afec6ec5@nixpkgs.nixlore.dev>
References: <422657@nixpkgs.nixlore.dev> <422657.patch.7201afec6ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422657#discussion_r2187029986
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -119,9 +123,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>          mkdir -p $out/{Applications/dbeaver.app,bin}
>          cp -R . $out/Applications/dbeaver.app
> -        makeWrapper $out/{Applications/dbeaver.app/Contents/MacOS,bin}/dbeaver \
> +        wrapProgram $out/Applications/dbeaver.app/Contents/MacOS/dbeaver \
>            --prefix PATH : "${openjdk21}/bin" \
>            --set JAVA_HOME "${openjdk21.home}"
> +        makeWrapper $out/{Applications/dbeaver.app/Contents/MacOS/dbeaver,bin/dbeaver}

Does `ln -s` work? This is wrapped twice
