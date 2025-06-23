From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-emoji-selector: init at 0.1.5-unstable-2025-06-12
Date: Mon, 23 Jun 2025 02:12:38 +0000
Message-ID: <418854.rc2160601029@nixpkgs.nixlore.dev>
In-Reply-To: <418854.rc2160267879@nixpkgs.nixlore.dev>
References: <418854@nixpkgs.nixlore.dev> <418854.rc2160267879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418854#discussion_r2160601029
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applet-emoji-selector/package.nix b/pkgs/by-name/co/cosmic-ext-applet-emoji-selector/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace justfile \
> +      --replace-fail './target/release' './target/${stdenv.hostPlatform.rust.cargoShortTarget}/release' \
> +      --replace-fail '~/.config/cosmic' "$out/share/cosmic"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

Nice.  Did't know nix-update-script can handle this.
