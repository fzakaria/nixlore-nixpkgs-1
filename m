From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 10:27:28 +0000
Message-ID: <396271.rc2029834322@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2029833988@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2029833988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2029834322
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    cp -r opt/freedownloadmanager/* $out/opt/${pname}/
> +    cp -r usr/share/* $out/share/
> +
> +    ln -s $out/opt/${pname}/fdm $out/bin/${pname}
> +
> +    ln -s $out/opt/${pname}/icon.png $out/share/pixmaps/${pname}.png
> +
> +    substituteInPlace $out/share/applications/freedownloadmanager.desktop \

(or [makeDesktopItem](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/trivial-build-helpers.chapter.md#usage-2-of-makedesktopitem) but that might be a bit overkill here)
