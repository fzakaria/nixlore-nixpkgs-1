From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edex-ui: init to 2.2.8
Date: Mon, 11 Nov 2024 10:46:07 +0000
Message-ID: <344553.rc1836455223@nixpkgs.nixlore.dev>
In-Reply-To: <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
References: <344553@nixpkgs.nixlore.dev> <344553.patch.77adf02c8929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344553#discussion_r1836455223
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edex-ui/package.nix b/pkgs/by-name/ed/edex-ui/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/GitSquared/edex-ui/releases/download/v${version}/${name}-${platform}.AppImage";
> +    hash = "sha256-yPKM1yHKAyygwZYLdWyj5k3EQaZDwy6vu3nGc7QC1oE=";
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop

Please replace all uses of pname by edex-ui

#277994
