From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Thu, 01 Aug 2024 22:10:57 +0000
Message-ID: <331560.rc1700928626@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1700883791@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1700883791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1700928626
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

I’m fine with anything :) I’m pretty sure `[[ $x -gt 1 ]]` is identical to `(( x >= 1 ))`, so it’s effectively the same as reverting my suggestion, but if we do up‐front validation of `$NIX_DEBUG` then they’re equivalent. I slightly prefer my conservative `test` version for the reasons given, but I wanted to make it clear that I wasn’t strenuously objecting to the effective undo.
