From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazing-marvin: init at 1.66.2
Date: Tue, 11 Mar 2025 06:43:36 +0000
Message-ID: <388330.rc1988507296@nixpkgs.nixlore.dev>
In-Reply-To: <388330.patch.4352a05bb32e@nixpkgs.nixlore.dev>
References: <388330@nixpkgs.nixlore.dev> <388330.patch.4352a05bb32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388330#discussion_r1988507296
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazing-marvin/package.nix b/pkgs/by-name/am/amazing-marvin/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/marvin.desktop $out/share/applications/marvin.desktop
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/marvin.png \
> +      $out/share/icons/hicolor/512x512/apps/marvin.png

Slightly more compact version (nit)
```suggestion
    install -Dm 444 ${appimageContents}/marvin.desktop -t $out/share/applications
    install -Dm 444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/marvin.png \
      -t $out/share/icons/hicolor/512x512/apps/
```
