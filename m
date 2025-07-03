From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf-asahi: init at 8
Date: Thu, 03 Jul 2025 17:23:13 +0000
Message-ID: <420806.rc2183323897@nixpkgs.nixlore.dev>
In-Reply-To: <420806.rc2177468401@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev> <420806.rc2177468401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806#discussion_r2183323897
X-GitHub-Login: flokli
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

https://github.com/nix-community/nixos-apple-silicon/pull/268#issuecomment-2608923793 describes why this doesn't work easily.

I'd still propose to closely follow how things are done in nixos-apple-silicon. We can always iterate on other attempts later.
