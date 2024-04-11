From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mediathekview: Add desktop file and add JVM options
Date: Thu, 11 Apr 2024 09:28:48 +0000
Message-ID: <278357.rc1560714343@nixpkgs.nixlore.dev>
In-Reply-To: <278357.patch.4ed99a51a77d@nixpkgs.nixlore.dev>
References: <278357@nixpkgs.nixlore.dev> <278357.patch.4ed99a51a77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278357#discussion_r1560714343
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -8,35 +8,61 @@ stdenv.mkDerivation rec {
> [...]
>  
>      makeWrapper ${jre}/bin/java $out/bin/mediathek \
> -      --add-flags "-jar $out/lib/MediathekView.jar" \
> +      --add-flags "${jvmArgs} -jar $out/lib/MediathekView.jar" \
>        --suffix LD_LIBRARY_PATH : "${libraryPath}"
>  
>      makeWrapper ${jre}/bin/java $out/bin/MediathekView \
>        --add-flags "-jar $out/lib/MediathekView.jar" \

This line needs to be removed. I get an error when runnung MediathekView:

```
./results/mediathekview/bin/MediathekView
Picked up _JAVA_OPTIONS: -Dsun.java2d.uiScale=2
Unknown options: '-XX:+UseShenandoahGC', '-XX:ShenandoahGCHeuristics=compact', '-XX:MaxRAMPercentage=50.0', '-XX:+UseStringDeduplication', '--add-opens=java.desktop/sun.awt.X11=ALL-UNNAMED', '-Dfile.encoding=UTF-8', '-DexternalUpdateCheck', '-jar'
```
