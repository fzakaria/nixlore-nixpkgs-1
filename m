From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptabase: init at 1.35.3
Date: Thu, 25 Jul 2024 00:20:55 +0000
Message-ID: <313918.rc1690615243@nixpkgs.nixlore.dev>
In-Reply-To: <313918.patch.35342f72d701@nixpkgs.nixlore.dev>
References: <313918@nixpkgs.nixlore.dev> <313918.patch.35342f72d701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313918#discussion_r1690615243
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heptabase/package.nix b/pkgs/by-name/he/heptabase/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    install -Dm444 ${appimageContents}/project-meta.desktop -t $out/share/applications
> +    cp -r ${appimageContents}/usr/share/icons $out/share

The icon ends up at `results/heptabase/share/icons/hicolor/0x0/apps/project-meta.png` which has two errors:

* `project-meta` should be `heptabase`
* `0x0` should be `512x512`

Please address both and update the `Icon=` field in the desktop entry to reflect the change
