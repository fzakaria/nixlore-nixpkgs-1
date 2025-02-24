From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: 2.12.2 -> 2.12.3
Date: Mon, 24 Feb 2025 18:57:21 +0000
Message-ID: <384356.rc1968243122@nixpkgs.nixlore.dev>
In-Reply-To: <384356.rc1968240937@nixpkgs.nixlore.dev>
References: <384356@nixpkgs.nixlore.dev> <384356.rc1968240937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384356#discussion_r1968243122
X-GitHub-Login: FliegendeWurst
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

The last replace uses `${version}`. I suppose I could put the other stuff in the patch.
