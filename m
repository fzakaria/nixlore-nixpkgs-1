From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlink-twitch-gui-bin: desktop icons
Date: Fri, 12 Apr 2024 09:24:17 +0000
Message-ID: <303275.rc1562292946@nixpkgs.nixlore.dev>
In-Reply-To: <303275.rc1562291046@nixpkgs.nixlore.dev>
References: <303275@nixpkgs.nixlore.dev> <303275.rc1562291046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303275#discussion_r1562292946
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
> @@ -92,8 +92,13 @@ stdenv.mkDerivation rec {
> [...]
> -    cp -r "${desktopItem}/share/applications" $out/share/
> +    ln -s $out/opt/${basename}/${basename} $out/bin/
> +    for res in 16 32 48 64 128 256; do
> +      install -Dm644 \
> +        icons/icon-"$res".png \
> +        $out/share/icons/hicolor/"$res"x"$res"/apps/${basename}.png
> +    done
> +    ln -s $desktopItem/share/applications $out/share/

```nix
  desktopItem = makeDesktopItem {
    name = basename;
    exec = basename;
    icon = basename;
    desktopName = "Streamlink Twitch GUI";
    genericName = meta.description;
    categories = [ "AudioVideo" "Network" ];
  };
```

Should be edited to
```nix
  desktopItems = [
    (makeDesktopItem {
      name = basename;
      exec = basename;
      icon = basename;
      desktopName = "Streamlink Twitch GUI";
      genericName = meta.description;
      categories = [ "AudioVideo" "Network" ];
    })
  ];
```
