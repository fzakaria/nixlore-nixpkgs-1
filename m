From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sat, 17 May 2025 08:59:43 +0000
Message-ID: <406725.rc2094063828@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2093982415@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2093982415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2094063828
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    cp assets/icon.svg $ASSETS_PATH/nordvpn.svg
> +    nordvpn_asset_prefix="nordvpn-" # hardcoded image prefix
> +    for file in assets/*; do
> +      cp "$file" "$ASSETS_PATH/''\${nordvpn_asset_prefix}$(basename "$file")"
> +    done
> +  '';
> +
> +  doCheck = false;

I'll update to run a subset of unit tests that do not require network access.
