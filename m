From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.119.3 -> 3.122.5, use appimage
Date: Thu, 18 Jan 2024 09:52:17 +0000
Message-ID: <278953.rc1457193544@nixpkgs.nixlore.dev>
In-Reply-To: <278953.rc1443183981@nixpkgs.nixlore.dev>
References: <278953@nixpkgs.nixlore.dev> <278953.rc1443183981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278953#discussion_r1457193544
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,61 +1,43 @@
> [...]
> -      icon=resources/icons/icon/$icon_size.png
> -      path=$out/share/icons/hicolor/$icon_size'x'$icon_size/apps/tutanota-desktop.png
> -      install -Dm644 $icon $path
> -    done
> +    install -Dm 444 ${appimageContents}/tutanota-desktop.desktop -t $out/share/applications
> +    install -Dm 444 ${appimageContents}/tutanota-desktop.png $out/share/pixmaps
>  
> -    makeWrapper ${electron}/bin/electron \

The way it is now works for my on Hyprland with XWayland. Using the args provided by @CactiChameleon9 it does not start for me. I think the relevant log line is this:

```
[57048:0118/104949.744896:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=139
```

Using mesa with an AMD card btw (don't know how relevant that is).
