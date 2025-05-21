From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] playwright-driver: use upstream chromium build
Date: Wed, 21 May 2025 21:53:13 +0000
Message-ID: <408861.rc2101231956@nixpkgs.nixlore.dev>
In-Reply-To: <408861.patch.c535a970d1f2@nixpkgs.nixlore.dev>
References: <408861@nixpkgs.nixlore.dev> <408861.patch.c535a970d1f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408861#discussion_r2101231956
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
> @@ -8,27 +8,102 @@
> [...]
> -        mkdir -p $out/chrome-linux
> +  chromium-linux = stdenv.mkDerivation {
> +    name = "playwright-chromium";
> +    src = fetchzip {
> +      url = "https://playwright.azureedge.net/builds/chromium/${revision}/chromium-${suffix}.zip";
> +      hash =
> +        {
> +          x86_64-linux = "sha256-9bK8HOGoQY5kYYfJypYHeuAoVlXIh/1tv1IsXPpUTpA=";

I believe this should be `sha256-7oQQCAIt1VJiMNFEJO40K8oENK/L0BICXm2D/3fZ8bA=` for x86_64-linux.

See: https://github.com/NixOS/nixpkgs/pull/383876#issuecomment-2899328703
