From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-emoji-selector: init at 0.1.5-unstable-2025-06-12
Date: Sun, 22 Jun 2025 15:54:54 +0000
Message-ID: <418854.rc2160388387@nixpkgs.nixlore.dev>
In-Reply-To: <418854.rc2160267879@nixpkgs.nixlore.dev>
References: <418854@nixpkgs.nixlore.dev> <418854.rc2160267879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418854#discussion_r2160388387
X-GitHub-Login: HeitorAugustoLN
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

I'm pretty sure that it will not
