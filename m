From: "LaPingvino" <LaPingvino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolt-workbench: init at 0.3.20
Date: Sun, 15 Jun 2025 17:00:18 +0000
Message-ID: <410265.rc2148524599@nixpkgs.nixlore.dev>
In-Reply-To: <410265.rc2134182254@nixpkgs.nixlore.dev>
References: <410265@nixpkgs.nixlore.dev> <410265.rc2134182254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410265#discussion_r2148524599
X-GitHub-Login: LaPingvino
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

Done
