From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: init at 17.1.6
Date: Wed, 27 Nov 2024 21:20:00 +0000
Message-ID: <344796.rc1861256677@nixpkgs.nixlore.dev>
In-Reply-To: <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
References: <344796@nixpkgs.nixlore.dev> <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344796#discussion_r1861256677
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    cp -r ${appimageContents}/usr/share $out/share
> +    substituteInPlace $out/share/applications/navicat.desktop \
> +      --replace-fail "Exec=navicat" "Exec=${pname}"

```suggestion
    substituteInPlace $out/share/applications/navicat.desktop \
      --replace-fail "Exec=navicat" "Exec=navicat-premium"
```
#277994
