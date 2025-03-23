From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Sun, 23 Mar 2025 10:02:27 +0000
Message-ID: <386864.rc2009066190@nixpkgs.nixlore.dev>
In-Reply-To: <386864.patch.6feaf10d4f4c@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev> <386864.patch.6feaf10d4f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#discussion_r2009066190
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
> @@ -28,7 +31,19 @@ appimageTools.wrapType2 {
>      mkdir -p $out/share/applications
>      cp -r ${appimageContents}/usr/share/icons $out/share
>      install -m 444 -D ${appimageContents}/lm-studio.desktop -t $out/share/applications
> +
> +    # Rename the main executable from lmstudio to lm-studio
> +    mv $out/bin/lmstudio $out/bin/lm-studio

You must also update `meta.mainProgram` then.
