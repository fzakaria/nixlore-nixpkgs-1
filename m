From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Fri, 18 Oct 2024 07:26:41 +0000
Message-ID: <349469.rc1806010467@nixpkgs.nixlore.dev>
In-Reply-To: <349469.patch.95854100383e@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.patch.95854100383e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1806010467
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -37,10 +37,15 @@ update_browser() {
>      name="$1"
>      suffix="$2"
>      arm64_suffix="${3:-$2-arm64}"
> +    if [ "$suffix" = "mac" ]; then

nit: maybe we can inverse that, i.e. call "update_browser firefox darwin"?
