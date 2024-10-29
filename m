From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Tue, 29 Oct 2024 15:51:40 +0000
Message-ID: <349469.rc1821108009@nixpkgs.nixlore.dev>
In-Reply-To: <349469.patch.95854100383e@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.patch.95854100383e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1821108009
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

I think we need to handle `browsers.webkit.revisionOverrides` either here or below ? At least for darwin, but the logic would probably be the same for all platforms.

Otherwise we might regress on older darwin releases compared to the current, impure approach on master (=unsandboxed playwright install).
