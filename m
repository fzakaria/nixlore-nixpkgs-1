From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ftb-app: init at 1.27.2
Date: Wed, 12 Mar 2025 09:55:05 +0000
Message-ID: <382405.rc1991091852@nixpkgs.nixlore.dev>
In-Reply-To: <382405.patch.ee4f1a853f12@nixpkgs.nixlore.dev>
References: <382405@nixpkgs.nixlore.dev> <382405.patch.ee4f1a853f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382405#discussion_r1991091852
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/ftb-app/package.nix b/pkgs/by-name/ft/ftb-app/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +        install -Dm644 ${appimageContents}/usr/share/icons/hicolor/$size/apps/ftb-app.png \
> +          $out/share/icons/hicolor/$size/apps/ftb-app.png
> +      done
> +
> +      install -Dm644 ${appimageContents}/ftb-app.desktop \
> +        $out/share/applications/ftb-app.desktop
> +      substituteInPlace $out/share/applications/ftb-app.desktop \
> +        --replace-fail 'Exec=AppRun' 'Exec=${placeholder "out"}/bin/ftb-app'

```suggestion
        --replace-fail 'Exec=AppRun' 'Exec=ftb-app'
```
#308324
