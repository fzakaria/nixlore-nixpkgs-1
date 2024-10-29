From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Tue, 29 Oct 2024 18:41:34 +0000
Message-ID: <349469.rc1821366269@nixpkgs.nixlore.dev>
In-Reply-To: <349469.rc1821108009@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.rc1821108009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1821366269
X-GitHub-Login: kalekseev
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

I don't see any reason to do this in this pr, it won't affect anything at the moment
