From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beekeeper-studio: fix build by updating it
Date: Sat, 22 Jun 2024 07:54:14 +0000
Message-ID: <321571.rc1649597073@nixpkgs.nixlore.dev>
In-Reply-To: <321571.patch.863df88d1cd6@nixpkgs.nixlore.dev>
References: <321571@nixpkgs.nixlore.dev> <321571.patch.863df88d1cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321571#discussion_r1649597073
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
> @@ -36,7 +36,7 @@ appimageTools.wrapType2 {
>      install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications/
>      install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps/
>      substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace 'Exec=AppRun --no-sandbox' 'Exec=${pname}'
> +      --replace-fail 'Exec=AppRun --no-sandbox' 'Exec=${pname}'
>    '';
>  
>    meta = with lib; {

Missing `sourceProvenance`
