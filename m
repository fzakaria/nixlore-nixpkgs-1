From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf-asahi: init at 8
Date: Thu, 03 Jul 2025 16:56:11 +0000
Message-ID: <420806.rc2183262671@nixpkgs.nixlore.dev>
In-Reply-To: <420806.rc2177468401@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev> <420806.rc2177468401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806#discussion_r2183262671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-FPrAzscc1ICSCQSqULaGLqG4UCq8GZU9XLV7TUSBBRM=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    find ucm2/conf.d -type f -exec install -Dm644 "{}" "$out/share/alsa/{}" \;

https://github.com/nix-community/nixos-apple-silicon/pull/268

This clears it up, we need the UCM configurations from `alsa-ucm-conf` together with the configurations from this package but there should just be a way to merge both packages together without needing to override via nixos modules.
