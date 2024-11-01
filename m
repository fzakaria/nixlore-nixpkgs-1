From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek-todo: init at 2.0.14
Date: Fri, 01 Nov 2024 18:37:51 +0000
Message-ID: <347525.rc1826171332@nixpkgs.nixlore.dev>
In-Reply-To: <347525.patch.c061ca35a8fc@nixpkgs.nixlore.dev>
References: <347525@nixpkgs.nixlore.dev> <347525.patch.c061ca35a8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347525#discussion_r1826171332
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      meta
> +      ;
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/{applications,sleek}
> +      cp -a ${appimageContents}/{locales,resources} $out/share/sleek
> +      cp -a ${appimageContents}/usr/share/icons $out/share
> +      install -Dm 444 ${appimageContents}/sleek.desktop $out/share/applications

You need to replace AppRun with `sleek-todo` in the desktop file.
