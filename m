From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Mon, 05 Feb 2024 15:29:10 +0000
Message-ID: <264513.rc1478437486@nixpkgs.nixlore.dev>
In-Reply-To: <264513.rc1477855024@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev> <264513.rc1477855024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#discussion_r1478437486
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +
> +  preBuild = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  postFixup = ''
> +    sed -i "/Exec=/c\Exec=$out/bin/menulibre" \

I managed to not need to patch the desktop file, but what if I had to? Is there some way to represent this `sed` command using `substituteInPlace`? As in find some text and replace the entire line that contains it with some other text.
