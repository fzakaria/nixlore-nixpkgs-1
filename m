From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worldpainter: init at 2.23.2
Date: Fri, 25 Oct 2024 07:15:37 +0000
Message-ID: <323644.rc1816128100@nixpkgs.nixlore.dev>
In-Reply-To: <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
References: <323644@nixpkgs.nixlore.dev> <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323644#discussion_r1816128100
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worldpainter/package.nix b/pkgs/by-name/wo/worldpainter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    install -Dm755 wpscript     "$out/"
> +    find .install4j/ -maxdepth 1 -type f -exec install -Dm644 {} "$out/.install4j/" \;
> +    find .install4j/user/ -maxdepth 1 -type f -exec install -Dm644 {} "$out/.install4j/user/" \;
> +
> +    mkdir -p $out/share/{pixmaps,applications}
> +    install -D -m 644 ${./worldpainter.png} $out/share/pixmaps/worldpainter.png
> +    install -D -m 644 ${./worldpainter.desktop} $out/share/applications/worldpainter.desktop
> +    echo "Exec=$out/worldpainter" >> $out/share/applications/worldpainter.desktop

```suggestion
    echo "Exec=worldpainter" >> $out/share/applications/worldpainter.desktop
```
