From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Wed, 29 Jan 2025 09:53:48 +0000
Message-ID: <294622.rc1933571885@nixpkgs.nixlore.dev>
In-Reply-To: <294622.rc1932104092@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.rc1932104092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1933571885
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    cp -R fits $out/share/xephem/
> +    cp -R gallery $out/share/xephem/
> +    cp -R help $out/share/xephem/
> +    cp -R lo $out/share/xephem/
> +    mkdir $out/etc
> +    echo "XEphem.ShareDir: $out/share/xephem" > $out/etc/XEphem
> +    installManPage xephem.1
> +    install -Dm644 XEphem.png -t $out/share/icons

Well it says:
> By default, apps should look in $HOME/.icons (for backwards compatibility), in $XDG_DATA_DIRS/icons and in /usr/share/pixmaps (in that order).

/usr/share/icons is not on that list, and my `/run/current-system/sw/share/icons` does not contain any application icons (only icon themes).
