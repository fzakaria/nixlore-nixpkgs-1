From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opennox{,-hd,-server}: init at 1.9.0-alpha13
Date: Mon, 04 Nov 2024 03:12:32 +0000
Message-ID: <353088.rc1827147846@nixpkgs.nixlore.dev>
In-Reply-To: <353088.r2412048468@nixpkgs.nixlore.dev>
References: <353088@nixpkgs.nixlore.dev> <353088.r2412048468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353088#discussion_r1827147846
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opennox/internal.nix b/pkgs/by-name/op/opennox/internal.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/opennox $out/bin/${pname}
> +
> +    install -Dm644 ../app/${fqpn}.metainfo.xml -t $out/share/metainfo
> +    install -Dm644 ../res/opennox_256.png $out/share/icons/hicolor/256x256/apps/${fqpn}.png
> +    install -Dm644 ../res/opennox_512.png $out/share/icons/hicolor/512x512/apps/${fqpn}.png
> +  '';

```suggestion
  postInstall =
    ''
      install -Dm644 ../app/${fqpn}.metainfo.xml -t $out/share/metainfo
      install -Dm644 ../res/opennox_256.png $out/share/icons/hicolor/256x256/apps/${fqpn}.png
      install -Dm644 ../res/opennox_512.png $out/share/icons/hicolor/512x512/apps/${fqpn}.png
    ''
    + lib.optionalString (pname == "opennox-hd" || pname == "opennox-server") ''
      mv $out/bin/opennox $out/bin/${pname}
    '';
```
