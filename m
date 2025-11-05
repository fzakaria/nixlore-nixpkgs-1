From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 05 Nov 2025 15:04:49 +0000
Message-ID: <404187.rc2494959120@nixpkgs.nixlore.dev>
In-Reply-To: <404187.rc2493996483@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.rc2493996483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2494959120
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -1,59 +1,166 @@
> [...]
> +        comment = "Free and open source manga reader";
> +        exec = meta.mainProgram;
> +        terminal = false;
> +        icon = pname;
> +        startupWMClass = pname;
> +        categories = [ "Utility" ];
> +        # suwayomi-server currently doesn't
> +        # support the tachiyomi scheme :(

Tachiyomi has a standardised way off adding repos using the tachiyomi scheme `tachiyomi://add-repo?url=<repo url here>`. This is currently not supported by Suwayomi Server but is supported by other major Tachiyomi derivates like Mihon.
You can add a `mimeTypes` field in `makeDesktopItem` that specifies `x-scheme-handler/tachiyomi` so that xdg-open uses the desktop file to handle those schemes. See https://www.freedesktop.org/software/appstream/docs/sect-AppStream-Misc-URIHandler.html
