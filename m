From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Thu, 01 Aug 2024 23:40:46 +0000
Message-ID: <331560.rc1701013728@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1700883791@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1700883791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1701013728
X-GitHub-Login: emilazy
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

Yep, it’s a feature. But did you know that `[[ $x =~ [a-z] ]]` and `[[ $x =~ "[a-z]" ]]` are also different because of the same feature? I mean, you learn these things eventually, but people get told “`[[ … ]]` is just like `[ … ]` except you don’t have to quote stuff”, and it’s actually more like “`[[ … ]]` is just like `[ … ]` except the quoting rules are *even more complicated and weird*”…
