From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karlyriceditor: init at 3.3
Date: Sun, 18 May 2025 00:43:52 +0000
Message-ID: <408147.rc2094289936@nixpkgs.nixlore.dev>
In-Reply-To: <408147.patch.0625ffaf9dce@nixpkgs.nixlore.dev>
References: <408147@nixpkgs.nixlore.dev> <408147.patch.0625ffaf9dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408147#discussion_r2094289936
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      ''
> +        mkdir -p $out/Applications
> +        mv karlyriceditor.app $out/Applications
> +      ''
> +    else
> +      ''
> +        install -Dm755 bin/karlyriceditor $out/bin/karlyriceditor
> +        install -Dm644 packages/karlyriceditor.desktop $out/share/applications/karlyriceditor.desktop

This desktop file contains `Icon=/usr/share/pixmaps/karlyriceditor.png`
Consider using `substituteInPlace` with `--replace-fail` to swap this value out to `Icon=karlyriceditor`
