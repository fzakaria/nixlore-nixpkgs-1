From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Wed, 17 Jul 2024 16:40:25 +0000
Message-ID: <323397.rc1681367295@nixpkgs.nixlore.dev>
In-Reply-To: <323397.patch.1ee322950d17@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev> <323397.patch.1ee322950d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#discussion_r1681367295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    name = "${pname}-${version}";
> +    targetPkgs = pkgs: [ xkeyboard_config ];
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/applications $out/share/icons/hicolor/scalable/apps
> +      install -m 444 -D ${plex-desktop}/meta/gui/plex-desktop.desktop $out/share/applications/plex-desktop.desktop
> +      substituteInPlace $out/share/applications/plex-desktop.desktop \
> +        --replace-warn \

```suggestion
        --replace-fail \
```
