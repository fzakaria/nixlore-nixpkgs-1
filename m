From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Phoenix & Dove: init at 2025.02.21.1
Date: Fri, 18 Jul 2025 17:09:20 +0000
Message-ID: <380398.rc2216539429@nixpkgs.nixlore.dev>
In-Reply-To: <380398.patch.4cc6935210a5@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev> <380398.patch.4cc6935210a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398#discussion_r2216539429
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dove/package.nix b/pkgs/by-name/do/dove/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +        url = "https://codeberg.org/celenity/Dove/raw/tag/${finalAttrs.version}/archives/dove.zip";
> +        hash = "sha256-wlFC9TMlMqMYCTFSiJ0JUUKi3hd6vRcNRovkAh3BSps=";
> +        stripRoot = false;
> +        # general.config.filename is hard-coded to mozilla.cfg in wrapFirefox, so removing this setting:
> +        postFetch = ''
> +          sed -i '/general.config.filename/d' $out/prefs/dove.js
> +        '';
> +      };

Again, we should be building from source
