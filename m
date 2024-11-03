From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Sun, 03 Nov 2024 11:45:49 +0000
Message-ID: <332658.rc1826963448@nixpkgs.nixlore.dev>
In-Reply-To: <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev> <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1826963448
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeshow/package.nix b/pkgs/by-name/fr/freeshow/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      meta
> +      ;
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/{applications,freeshow}
> +      cp -a ${appimageContents}/{locales,resources} $out/share/freeshow
> +      cp -a ${appimageContents}/usr/share/icons $out/share
> +      install -Dm 444 ${appimageContents}/freeshow.desktop $out/share/applications

You need to replace `AppRun` with `freeshow` in the desktop file.
