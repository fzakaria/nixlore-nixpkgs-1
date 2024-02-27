From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: log build hooks as they run
Date: Tue, 27 Feb 2024 03:29:35 +0000
Message-ID: <290081.rc1503588587@nixpkgs.nixlore.dev>
In-Reply-To: <290081.rc1503506459@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev> <290081.rc1503506459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081#discussion_r1503588587
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -100,10 +138,13 @@ _callImplicitHook() {
> [...]
>      if declare -F "$hookName" > /dev/null; then
> +        echo "calling implicit '$hookName' function hook"
>          "$hookName"
>      elif type -p "$hookName" > /dev/null; then
> +        echo "sourcing implicit '$hookName' script hook"
>          source "$hookName"
>      elif [ -n "${!hookName:-}" ]; then
> +        echo "evaling implicit '$hookName' string hook"

A lot of my time spent debugging this ended up actually amounting to figuring out what implicit hooks *are* and where they come from and why there's a separate, special mechanism for them in stdenv 😅

So I completely agree; a rename of the concept would be very helpful. "Immediate" is decent, but further bikeshedding can be at a later date
