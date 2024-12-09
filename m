From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenere: init at 0.11.2
Date: Mon, 09 Dec 2024 22:56:32 +0000
Message-ID: <363556.rc1876877861@nixpkgs.nixlore.dev>
In-Reply-To: <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev> <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556#discussion_r1876877861
X-GitHub-Login: getchoo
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

I think a better alternative here would be to patch the creation of the configuration directory -- assuming it's not already, which seems to be the case with the [data directory](https://github.com/pythops/tenere/blob/0f3181ab23066aa69aa4fec387a7e16578078179/src/main.rs#L51) at least
