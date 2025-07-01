From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf-asahi: init at 8
Date: Tue, 01 Jul 2025 12:21:49 +0000
Message-ID: <420806.rc2177468401@nixpkgs.nixlore.dev>
In-Reply-To: <420806.patch.2ec2fd7aaa07@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev> <420806.patch.2ec2fd7aaa07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806#discussion_r2177468401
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

I don't understand, this greatly differs from the package in nixos-apple-silicon (which reuses alsa-ucm-conf).

I didn't check that expression in nixpkgs, but the nixos-apple-silicon variant explicitly overrides `postInstall` to copy over things from `$src/ucm2`, which we don't seem to be doing here:

https://github.com/nix-community/nixos-apple-silicon/blob/3ddc251d2acce5019b0fa770e224d068610a34e4/apple-silicon-support/packages/alsa-ucm-conf-asahi/default.nix#L20

Did you compare the produced outputs?
