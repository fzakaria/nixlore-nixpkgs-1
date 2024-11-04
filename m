From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Mon, 04 Nov 2024 10:57:56 +0000
Message-ID: <349469.rc1827548448@nixpkgs.nixlore.dev>
In-Reply-To: <349469.rc1821108009@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.rc1821108009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1827548448
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -30,18 +30,38 @@ replace_sha() {
> [...]
>  
>  update_browser() {
>      name="$1"
> -    suffix="$2"
> -    arm64_suffix="${3:-$2-arm64}"
> +    platform="$2"
> +    stripRoot="false"
> +    if [ "$platform" = "darwin" ]; then

> Can you elaborate on this, I don't quite understand how can we support old macos versions?

Sure, could have phrased this better! My line of thinking was: The current, impure `playwright install` probably handles `revisionOverrides` correctly, i.e. downloads a different binary on older macos releases.
If we don't handle this here, we always default to the binary for the latest macos supported in browser.json, no?
