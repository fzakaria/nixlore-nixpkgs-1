From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upscayl: darwin support, add darwin maintainer
Date: Thu, 27 Feb 2025 22:42:02 +0000
Message-ID: <372657.rc1974445985@nixpkgs.nixlore.dev>
In-Reply-To: <372657.rc1974431445@nixpkgs.nixlore.dev>
References: <372657@nixpkgs.nixlore.dev> <372657.rc1974431445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372657#discussion_r1974445985
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl/linux.nix b/pkgs/by-name/up/upscayl/linux.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    cp ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
> +    cp ${appimageContents}/${pname}.png $out/share/pixmaps/${pname}.png
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
> +
> +    wrapProgram $out/bin/${pname} \

@SuperSandro2000 fixed, thanks!
