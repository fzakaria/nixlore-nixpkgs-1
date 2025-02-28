From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: 2.12.2 -> 2.12.3
Date: Fri, 28 Feb 2025 22:00:56 +0000
Message-ID: <384356.rc1976054533@nixpkgs.nixlore.dev>
In-Reply-To: <384356.rc1968240937@nixpkgs.nixlore.dev>
References: <384356@nixpkgs.nixlore.dev> <384356.rc1968240937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384356#discussion_r1976054533
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/key/package.nix b/pkgs/by-name/ke/key/package.nix
> @@ -19,20 +22,35 @@ let
> [...]
> +  postPatch = ''
> +    substituteInPlace build.gradle \
> +      --replace-fail 'id "org.checkerframework"' '//' \
> +      --replace-fail 'apply plugin: "org.checkerframework"' "" \
> +      --replace-fail 'checkerFramework' "//" \
> +      --replace-fail 'def anchor = "git merge-base HEAD origin/main".execute().getText()' 'return []'
> +    substituteInPlace key.core/build.gradle \
> +      --replace-fail '"git rev-parse $args".execute().text.trim()' '"${version}"'

I think it'd be clearer in a patch, yes.

You could even include the last one if you do something like this:

https://github.com/NixOS/nixpkgs/blob/6421090605340b29544ff9fc9e6f5a850fe759f8/pkgs/games/shattered-pixel-dungeon/summoning-pixel-dungeon/default.nix#L21-L28

https://github.com/NixOS/nixpkgs/blob/6421090605340b29544ff9fc9e6f5a850fe759f8/pkgs/games/shattered-pixel-dungeon/summoning-pixel-dungeon/disable-git-version.patch#L26
