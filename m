From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.119.3 -> 3.122.5, use appimage
Date: Mon, 29 Jan 2024 13:15:45 +0000
Message-ID: <278953.rc1469576678@nixpkgs.nixlore.dev>
In-Reply-To: <278953.rc1443183981@nixpkgs.nixlore.dev>
References: <278953@nixpkgs.nixlore.dev> <278953.rc1443183981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278953#discussion_r1469576678
X-GitHub-Login: WolfangAukang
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

Yeah, agree. Like I said above, I don't use Wayland, so I am really depending on other people to test this. Rather leave this task to someone that uses Wayland.
