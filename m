From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sunsama: init at 3.1.1
Date: Sat, 05 Jul 2025 08:32:45 +0000
Message-ID: <421084.rc2186966066@nixpkgs.nixlore.dev>
In-Reply-To: <421084.patch.2bf668936b19@nixpkgs.nixlore.dev>
References: <421084@nixpkgs.nixlore.dev> <421084.patch.2bf668936b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421084#discussion_r2186966066
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunsama/package.nix b/pkgs/by-name/su/sunsama/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  extraInstallCommands = ''
> +    install -Dm444 ${appimageContents}/sunsama.desktop $out/share/applications/sunsama.desktop
> +    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/sunsama.png $out/share/pixmaps/sunsama.png

```suggestion
    install -Dm444 {${appimageContents}/usr,$out}/share/icons/hicolor/512x512/apps/sunsama.png
```

`$PREFIX/share/pixmaps` isn't in freedesktop specification actually, only `/usr/share/pixmaps`
