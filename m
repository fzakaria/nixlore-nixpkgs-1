From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 03 Feb 2025 00:51:20 +0000
Message-ID: <348390.rc1938639398@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896193899@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896193899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1938639398
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnspy/wrapper.nix b/pkgs/by-name/dn/dnspy/wrapper.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    if [ ! -d "$WINEPREFIX" ]; then
> +      mkdir -p "$WINEPREFIX"
> +      ${lib.getExe' wine "wineboot"} -u
> +    fi
> +
> +    exec "$WINE" "''${ENTRYPOINT:-${lib.getExe dnspy}}" "$@"
> +  '';

I don't think you can make it expand variables at runtime (which is needed for `WINEPREFIX`) without `--run`, which would defeat the point.
