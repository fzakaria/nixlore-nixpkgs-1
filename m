From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 19:59:00 +0000
Message-ID: <331491.rc1700766536@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1700766536
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      for dir in examples library nodes doc environments meshes export; do
> +        cp -R $src/$dir $out/libexec
> +      done
> +
> +      install -D -m 644 $src/doc/_static/icon.png -t $out/share/icons/hicolor/256x256/apps/
> +
> +      mkdir -p $out/bin
> +      ln -s $out/libexec/material-maker $out/bin/material-maker

`$out/libexec` should be for “executable programs to be run by other programs rather than by users” 

It feels like it's not the appropriate place to put all of these things, but on the other hands I don't have an idea for another place that does not feel "wrong"
