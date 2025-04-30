From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Wed, 30 Apr 2025 01:12:47 +0000
Message-ID: <309327.rc2067701009@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2067701009
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/unwrapped.nix b/pkgs/by-name/ol/olympus/unwrapped.nix
> @@ -0,0 +1,106 @@
> [...]
> +    install -Dm644 lib-linux/olympus.desktop $out/share/applications/olympus.desktop
> +    install -Dm644 src/data/icon.png $out/share/icons/hicolor/128x128/apps/olympus.png
> +    install -Dm644 LICENSE $out/share/licenses/${pname}/LICENSE
> +  '';
> +
> +  passthru = {
> +    updateScript = ./update.sh;
> +  };

I think this should be moved to the wrapped package. Also I think we need to put the unwrapped package in the `passthru` of the wrapped package (otherwise the unwrapped package is inaccessible from a nix expression). Therefore, remove `passthru` in the unwrapped package, and write `passthru = { unwrapped = olympus-unwrapped; updateScript = ./update.sh; };` in the wrapped package.
