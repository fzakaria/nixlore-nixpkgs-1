From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kbd: split man & scripts outputs
Date: Wed, 25 Jun 2025 16:23:41 +0000
Message-ID: <417804.rc2167131056@nixpkgs.nixlore.dev>
In-Reply-To: <417804.patch.298d39ede3dd@nixpkgs.nixlore.dev>
References: <417804@nixpkgs.nixlore.dev> <417804.patch.298d39ede3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417804#discussion_r2167131056
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -76,22 +79,25 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
> -    for i in $out/bin/unicode_{start,stop}; do
> -      substituteInPlace "$i" \
> -        --replace /usr/bin/tty ${coreutils}/bin/tty
> +    for script in unicode_{start,stop}; do
> +      substituteInPlace ''${!outputBin}/$script \
> +        --replace-fail /usr/bin/tty ${coreutils}/bin/tty
> +      moveToOutput "bin/$script" "$unicodeScripts"

This seems to be broken. The build fails for me with:

```
❯ nix-build -A pkgs.kbd
...
substitute(): ERROR: file '/nix/store/56rajyapplc5v18xq15487b2a6h6yz95-kbd-2.7.1/unicode_start' does not exist
...
```

This seems to work:

```suggestion
    for script in unicode_{start,stop}; do
      substituteInPlace ''${!outputBin}/bin/$script \
        --replace-fail /usr/bin/tty ${coreutils}/bin/tty
      moveToOutput "bin/$script" "$unicodeScripts"
```
