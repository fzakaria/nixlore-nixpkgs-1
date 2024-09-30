From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cables: init at 0.3.2
Date: Mon, 30 Sep 2024 21:27:44 +0000
Message-ID: <345452.rc1781753329@nixpkgs.nixlore.dev>
In-Reply-To: <345452.patch.927c06e0aa52@nixpkgs.nixlore.dev>
References: <345452@nixpkgs.nixlore.dev> <345452.patch.927c06e0aa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345452#discussion_r1781753329
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +pkgs.appimageTools.wrapType2 {
> +  inherit name src;
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}
> +
> +    install -m 444 -D ${appimageContents}/${name}.desktop $out/share/applications/${pname}.desktop
> +    install -m 444 -D ${appimageContents}/${name}.png $out/share/icons/hicolor/512x512/apps/${pname}.png

```suggestion
    install -m 444 -D ${appimageContents}/${name}.desktop $out/share/applications/cables.desktop
    install -m 444 -D ${appimageContents}/${name}.png $out/share/icons/hicolor/512x512/apps/cables.png
```
