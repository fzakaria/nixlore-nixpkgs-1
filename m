From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: build from source
Date: Sun, 28 Apr 2024 13:13:36 +0000
Message-ID: <306292.rc1582156038@nixpkgs.nixlore.dev>
In-Reply-To: <306292.patch.866e047b0b6b@nixpkgs.nixlore.dev>
References: <306292@nixpkgs.nixlore.dev> <306292.patch.866e047b0b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306292#discussion_r1582156038
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -1,49 +1,93 @@
> [...]
> -      --suffix LD_LIBRARY_PATH : "${libraryPath}"
> +    install -m644 /build/source/target/MediathekView.jar $out/lib
> +    cp ${src}/res/MediathekView.svg $out/share/icons/hicolor/512x512/apps/de.mediathekview.MediathekView.svg
>  
> -    makeWrapper ${jre}/bin/java $out/bin/MediathekView_ipv4 \
> -      --add-flags "-Djava.net.preferIPv4Stack=true -jar $out/lib/MediathekView.jar" \
> -      --suffix LD_LIBRARY_PATH : "${libraryPath}"
> +    makeShellWrapper ${jdk}/bin/java $out/bin/mediathek \

Upstream this is MediathekView now. I think we should change it as well.
