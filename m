From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Mon, 04 Nov 2024 07:45:48 +0000
Message-ID: <332658.rc1827304651@nixpkgs.nixlore.dev>
In-Reply-To: <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev> <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1827304651
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeshow/package.nix b/pkgs/by-name/fr/freeshow/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/{applications,freeshow}
> +      cp -a ${appimageContents}/{locales,resources} $out/share/freeshow
> +      cp -a ${appimageContents}/usr/share/icons $out/share
> +      install -Dm 444 ${appimageContents}/freeshow.desktop $out/share/applications
> +      substituteInPlace $out/share/applications/freeshow.desktop \
> +      --replace-warn 'Exec=AppRun' 'Exec=${pname}'

```suggestion
      --replace-warn 'Exec=AppRun' 'Exec=freeshow'
```
#277994
