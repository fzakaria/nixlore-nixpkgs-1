From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kbd: split man & scripts outputs
Date: Thu, 26 Jun 2025 06:22:00 +0000
Message-ID: <417804.rc2168238121@nixpkgs.nixlore.dev>
In-Reply-To: <417804.rc2167131056@nixpkgs.nixlore.dev>
References: <417804@nixpkgs.nixlore.dev> <417804.rc2167131056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417804#discussion_r2168238121
X-GitHub-Login: doronbehar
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

Thanks for noticing! Fixed now.
