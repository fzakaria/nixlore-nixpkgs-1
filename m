From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Thu, 01 Aug 2024 22:06:17 +0000
Message-ID: <331560.rc1700925604@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1700883791@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1700883791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1700925604
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -12,7 +12,7 @@ fi
>  
>  shopt -s inherit_errexit
>  
> -if (( "${NIX_DEBUG:-0}" >= 6 )); then
> +if test "${NIX_DEBUG:-0}" -ge 6; then

> I’m fine with this.

Do you mean with @tie's proposed update, or with the original `test`?
