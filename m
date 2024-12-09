From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] golden-cheetah-bin: 3.6 -> 3.7DEV2410, add darwin
Date: Mon, 09 Dec 2024 04:56:55 +0000
Message-ID: <363290.rc1875344772@nixpkgs.nixlore.dev>
In-Reply-To: <363290.rc1875133534@nixpkgs.nixlore.dev>
References: <363290@nixpkgs.nixlore.dev> <363290.rc1875133534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363290#discussion_r1875344772
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golden-cheetah-bin/package.nix b/pkgs/by-name/go/golden-cheetah-bin/package.nix
> @@ -1,38 +1,92 @@
> [...]
> +      mkdir -p $out/share/pixmaps
> +      cp ${appimageContents}/GoldenCheetah.desktop $out/share/applications/
> +      substituteInPlace $out/share/applications/GoldenCheetah.desktop --replace-fail \
> +        "Exec=GoldenCheetah" "Exec=QT_PLUGIN_PATH= GoldenCheetah"
> +      cp ${appimageContents}/gc.png $out/share/pixmaps/
> +    '';
> +
> +    passthru.updateScript = nix-update-script { };

Yes. It actually didn't really work before either, since upstream changed the version format. I removed it
