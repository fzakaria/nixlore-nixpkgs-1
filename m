From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: fix app bundle on darwin
Date: Sat, 05 Jul 2025 09:26:18 +0000
Message-ID: <422657.rc2187013598@nixpkgs.nixlore.dev>
In-Reply-To: <422657.rc2187006643@nixpkgs.nixlore.dev>
References: <422657@nixpkgs.nixlore.dev> <422657.rc2187006643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422657#discussion_r2187013598
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -117,9 +121,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        ''
>          runHook preInstall
>  
> -        mkdir -p $out/{Applications/dbeaver.app,bin}
> +        mkdir -p $out/Applications/dbeaver.app
>          cp -R . $out/Applications/dbeaver.app
> -        makeWrapper $out/{Applications/dbeaver.app/Contents/MacOS,bin}/dbeaver \
> +        wrapProgram $out/Applications/dbeaver.app/Contents/MacOS/dbeaver \

I’m guessing no one uses the command line to launch this GUI program? so I removed it.
