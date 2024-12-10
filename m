From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenere: init at 0.11.2
Date: Tue, 10 Dec 2024 04:51:47 +0000
Message-ID: <363556.rc1877303542@nixpkgs.nixlore.dev>
In-Reply-To: <363556.rc1876877861@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev> <363556.rc1876877861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556#discussion_r1877303542
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    wrapProgram $out/bin/tenere \
> +      --run '
> +        CONFIG_DIR="''${XDG_CONFIG_HOME:-$HOME/.config}/tenere"
> +        DATA_DIR="''${XDG_DATA_HOME:-$HOME/.local/share}/tenere"
> +        mkdir -p "$CONFIG_DIR"
> +        mkdir -p "$DATA_DIR"
> +        chown "$(id -u):$(id -g)" "$CONFIG_DIR" "$DATA_DIR" 2>/dev/null || true
> +        chmod 755 "$CONFIG_DIR" "$DATA_DIR"

Correct, tenere already takes care of the data directory.  And the config directory is something the user can create manually until tenere supports interactive config generations like https://github.com/sigoden/aichat does
