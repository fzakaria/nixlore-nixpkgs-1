From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Thu, 01 Aug 2024 23:36:38 +0000
Message-ID: <331560.rc1701010465@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1700883791@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1700883791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1701010465
X-GitHub-Login: tie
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

>`[[ $x = *$y ]]` is not the same as `[[ $x = "*$y" ]]`

Uh, yes, this is a feature (glob matching)? But yeah Bash and “Unix” shells in general have some rea-a-ally weird edge cases that I can’t explain sometimes, e.g. https://github.com/NixOS/nixpkgs/pull/328208#discussion_r1683566765.

That said, I’m usually fine with anything as well, but I prefer the code base to be consistent, and unfortunately Bash (and its syntax) is deep-rooted in Nixpkgs’s stdenv, so we might as well use it to its full potential…

FWIW in most cases `[[ … ]]` is identical to `[ … ]` (i.e. `test`) but is an expression instead of command.
