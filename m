From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armagetronad: fix desktop icon
Date: Mon, 29 Jan 2024 04:09:06 +0000
Message-ID: <284098.rc1469055171@nixpkgs.nixlore.dev>
In-Reply-To: <284098.rc1468951027@nixpkgs.nixlore.dev>
References: <284098@nixpkgs.nixlore.dev> <284098.rc1468951027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284098#discussion_r1469055171
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
> @@ -129,6 +129,12 @@ let
>        nativeBuildInputs = [ autoconf automake gnum4 pkg-config which python3 ]
>          ++ extraNativeBuildInputs;
>  
> +      postInstall = lib.optionalString (!dedicatedServer) ''
> +        mkdir -p $out/share/{applications,icons/hicolor}
> +        ln -s $out/share/games/armagetronad/desktop/armagetronad.desktop $out/share/applications/

`nix build '.#armagetronad."0.4"'` btw.
