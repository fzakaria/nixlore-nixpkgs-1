From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Tue, 03 Dec 2024 15:32:42 +0000
Message-ID: <279545.rc1867949826@nixpkgs.nixlore.dev>
In-Reply-To: <279545.patch.0b129ef14b86@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev> <279545.patch.0b129ef14b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1867949826
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
> @@ -1,35 +1,72 @@
> [...]
>  
> -  extraInstallCommands = ''
> -    install -m 444 -D ${appimageContents}/zulip.desktop $out/share/applications/zulip.desktop
> -    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/zulip.png \
> -      $out/share/icons/hicolor/512x512/apps/zulip.png
> -    substituteInPlace $out/share/applications/zulip.desktop \
> -      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
> +    makeShellWrapper '${electron_32}/bin/electron' "$out/bin/zulip" \

```suggestion
    makeShellWrapper '${lib.getExe electron_32}' "$out/bin/zulip" \
```
