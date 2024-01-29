From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.119.3 -> 3.122.5, use appimage
Date: Mon, 29 Jan 2024 09:33:05 +0000
Message-ID: <278953.rc1469306992@nixpkgs.nixlore.dev>
In-Reply-To: <278953.rc1443183981@nixpkgs.nixlore.dev>
References: <278953@nixpkgs.nixlore.dev> <278953.rc1443183981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278953#discussion_r1469306992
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

If you leave it in its current form (the one in this PR), it will continue to work for everyone, no? Save the wayland stuff for another PR.
