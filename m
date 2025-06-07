From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolt-workbench: init at 0.3.20
Date: Sat, 07 Jun 2025 22:11:05 +0000
Message-ID: <410265.rc2134182254@nixpkgs.nixlore.dev>
In-Reply-To: <410265.patch.95972a8689d1@nixpkgs.nixlore.dev>
References: <410265@nixpkgs.nixlore.dev> <410265.patch.95972a8689d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410265#discussion_r2134182254
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolt-workbench/package.nix b/pkgs/by-name/do/dolt-workbench/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
> +    cp -r ${appimageContents}/usr/share/icons $out/share

If i would have anything to say, it would probably be about the usage of `pname` here, which is discouraged. But honestly that isn't too big of a deal, and you went already by many change requests :sweat_smile:
