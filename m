From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf-asahi: init at 8
Date: Thu, 03 Jul 2025 17:11:26 +0000
Message-ID: <420806.rc2183300661@nixpkgs.nixlore.dev>
In-Reply-To: <420806.rc2177468401@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev> <420806.rc2177468401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806#discussion_r2183300661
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

Perhaps this derivation can be used to install just the asahi ucm configurations and then downstream in nixos-apple-silicon, a dummy attribute can be created to combine both packages so that the env variable can be set up properly? 

A lot of asahi stuff assumes FHS compliant systems (like Fedora) so that isn't immediately obvious if one is looking at just the RPM artifacts (like I was doing until now).
