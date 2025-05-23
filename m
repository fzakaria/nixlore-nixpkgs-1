From: "LaPingvino" <LaPingvino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolt-workbench: init at 0.3.20
Date: Fri, 23 May 2025 20:49:59 +0000
Message-ID: <410265.rc2105399998@nixpkgs.nixlore.dev>
In-Reply-To: <410265.rc2105370541@nixpkgs.nixlore.dev>
References: <410265@nixpkgs.nixlore.dev> <410265.rc2105370541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410265#discussion_r2105399998
X-GitHub-Login: LaPingvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolt-workbench/package.nix b/pkgs/by-name/do/dolt-workbench/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +in
> +pkgs.appimageTools.wrapType2 {
> +  inherit pname version src;
> +  pkgs = pkgs;
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

Applied fix in new push
