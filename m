From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: log build hooks as they run
Date: Tue, 27 Feb 2024 03:07:55 +0000
Message-ID: <290081.rc1503576591@nixpkgs.nixlore.dev>
In-Reply-To: <290081.rc1503506459@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev> <290081.rc1503506459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081#discussion_r1503576591
X-GitHub-Login: philiptaron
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

That's definitely good enough. Thanks for the example.

I wonder (and this isn't for this review) whether "implicit" is the right name for this concept, and whether "immediate" or "derivation-supplied" might be a better name. In fact, _from the perspective of the derivation or package author_, they might be thought of as "explicit" hooks as opposed to the "implicit" ones that come from elsewhere. An irony if so.
