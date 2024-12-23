From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 23 Dec 2024 23:14:13 +0000
Message-ID: <348390.rc1896193899@nixpkgs.nixlore.dev>
In-Reply-To: <348390.patch.807bc798a713@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.patch.807bc798a713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896193899
X-GitHub-Login: GGG-KILLER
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

Can't `makeWrapper` be used for this?
