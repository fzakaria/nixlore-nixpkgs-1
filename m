From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Thu, 25 Jan 2024 08:30:08 +0000
Message-ID: <283701.rc1466006840@nixpkgs.nixlore.dev>
In-Reply-To: <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1466006840
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnium/default.nix b/pkgs/development/web/insomnium/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    meta = meta // { platforms = [ "x86_64-linux" ]; };
> +
> +    extraInstallCommands = ''
> +      mv $out/bin/${name} $out/bin/${pname}
> +
> +      mkdir -p $out/share/applications $out/share/icons
> +      install -D ${icon} $out/share/icons/hicolor/scalable/apps/${pname}.svg
> +      cp -r ${desktopItem} $out/share/applications/${name}.desktop

A minor refactor
```suggestion
      install -D ${icon} $out/share/icons/hicolor/scalable/apps/${pname}.svg
      mkdir -p $out/share/applications
      cp -r ${desktopItem} $out/share/applications/${name}.desktop
```
