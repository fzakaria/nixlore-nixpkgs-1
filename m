From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Sat, 30 Dec 2023 03:46:36 +0000
Message-ID: <277459.rc1438466041@nixpkgs.nixlore.dev>
In-Reply-To: <277459.patch.39dc8f893c3a@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.patch.39dc8f893c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438466041
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  # WEBKIT_DISABLE_COMPOSITING_MODE essential in NVIDIA + compositor https://github.com/NixOS/nixpkgs/issues/212064#issuecomment-1400202079
> +  postFixup = ''
> +    wrapProgram "$out/bin/treedome" \
> +      --set WEBKIT_DISABLE_COMPOSITING_MODE 1

I think this might be best left set in the user's environment, instead of this derivation. Disabling accelerated compositing when it's not causing problems could negatively impact rendering performance for no reason.

Looks like [a few other packages do this as well](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20WEBKIT_DISABLE_COMPOSITING_MODE&type=code), so maybe it's not as big of a deal as I assume.
