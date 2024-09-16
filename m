From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Mon, 16 Sep 2024 15:24:17 +0000
Message-ID: <298944.rc1761371257@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1761007873@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1761007873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1761371257
X-GitHub-Login: phaer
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

Didn't find an env var while looking for it and was unsure how to best pass browser-specific wrapperArgs through the whole machinery.

But: there's a parameter in playwright python to set command-line flags, so I adapted the test. Also, --headless seems to be good enough these days.
