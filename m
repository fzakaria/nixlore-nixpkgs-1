From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Tue, 23 Jul 2024 07:24:31 +0000
Message-ID: <294314.rc1687560690@nixpkgs.nixlore.dev>
In-Reply-To: <294314.rc1687548129@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.rc1687548129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1687560690
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -60,10 +60,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # The hint is a courtesy of https://unix.stackexchange.com/a/267438
>    postPatch = ''
> -    for f in $(find src/ -type f); do
> -      grep -q "/bin/cat" "$f" && substituteInPlace "$f" \
> -        --replace-fail '/bin/cat' '${lib.getExe' coreutils "cat"}' || true
> +    for f in $(find src/ -type f -print0 |\
> +                 xargs -0 -I@ sh -c 'grep -q "/bin/cat" "$1" && echo "$1"' sh @); do
> +      substituteInPlace "$f" --replace-fail '/bin/cat' '${lib.getExe' coreutils "cat"}'

> Hmm how many files are we talking about? Would it be possible perhaps to maintain a list of them, and simplify this part a bit?

BTW I found [this upstream issue](https://github.com/latchset/clevis/issues/61) and [PR](https://github.com/latchset/clevis/pull/64).. Perhaps it'd be much more elegent to use a `fetchpatch` with the revert flag?
