From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: add desktop entry & icon, enable wayland ime
Date: Sun, 25 Aug 2024 13:06:01 +0000
Message-ID: <337021.rc1730334952@nixpkgs.nixlore.dev>
In-Reply-To: <337021.patch.7941f311e0bc@nixpkgs.nixlore.dev>
References: <337021@nixpkgs.nixlore.dev> <337021.patch.7941f311e0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337021#discussion_r1730334952
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -20,6 +22,15 @@ let
>    };
>  
>    platformId = platformIds.${stdenv.system} or (throw "Unsupported platform: ${stdenv.system}");
> +
> +  desktopEntry = makeDesktopItem {
> +    name = "siyuan";
> +    desktopName = "Siyuan";

```suggestion
    desktopName = "SiYuan";
```

Not very important, but upstream also capitalizes the letter Y.

Here's upstream's .desktop file:
```
[Desktop Entry]
Name=SiYuan
Exec=/opt/SiYuan/siyuan %U
Terminal=false
Type=Application
Icon=siyuan
StartupWMClass=SiYuan
Comment=Refactor your thinking
Categories=Utility;
```

If you want to, you can change the category / comment too. Those being different is not a huge deal, so it's fine to leave it as is IMO.
