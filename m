From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Mon, 16 Sep 2024 11:54:40 +0000
Message-ID: <298944.rc1761007873@nixpkgs.nixlore.dev>
In-Reply-To: <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1761007873
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
> @@ -0,0 +1,30 @@
> [...]
> +    # See here for the Chrome options:
> +    # https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-908637738
> +    # We add --disable-gpu to be able to run in gpu-less environments such
> +    # as headless nixos test vms.
> +    makeWrapper ${chromium}/bin/chromium $out/chrome-linux/chrome \
> +      --set-default SSL_CERT_FILE /etc/ssl/certs/ca-bundle.crt \
> +      --set-default FONTCONFIG_FILE ${fontconfig} \
> +      --add-flags "--disable-gpu"

have you disabled the GPU just to pass the tests ? it could prove quite annoying for most users. I suggest to either add a `wrapperArgs` argument so that one can override the wrapper or maybe simpler, export some environment variable to disable GPU from within the nixos test. There must be one ?
