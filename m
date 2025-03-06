From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Configure with -Db_lundef=false for FreeBSD
Date: Thu, 06 Mar 2025 22:43:40 +0000
Message-ID: <387502.rc1984150095@nixpkgs.nixlore.dev>
In-Reply-To: <387502.rc1983116360@nixpkgs.nixlore.dev>
References: <387502@nixpkgs.nixlore.dev> <387502.rc1983116360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387502#discussion_r1984150095
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
> @@ -26,6 +26,11 @@ mesonConfigurePhase() {
>          "--buildtype=${mesonBuildType:-plain}"
>      )
>  
> +    # --no-undefined is universally a bad idea on freebsd because environ is in the csu
> +    if [[ "@hostPlatform@" = *-freebsd ]]; then

suggestion applied
