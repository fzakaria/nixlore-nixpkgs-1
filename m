From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lightning-terminal: init `updateScript`
Date: Sun, 06 Jul 2025 14:28:45 +0000
Message-ID: <422751.rc2188351442@nixpkgs.nixlore.dev>
In-Reply-To: <422751.rc2187683533@nixpkgs.nixlore.dev>
References: <422751@nixpkgs.nixlore.dev> <422751.rc2187683533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422751#discussion_r2188351442
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -75,24 +100,92 @@ buildGoModule rec {
> [...]
> +    })
> +    {
> +      command = [
> +        (writeShellScript "update-hashes.sh" ''
> +          set -euxo pipefail
> +
> +          initialPath="${lib.concatStringsSep " " stdenv.initialPath} ${gitMinimal} ${nurl}"
> +          . ${../../../../pkgs/stdenv/generic/setup.sh}

@starius, oh yes indeed, thanks! I did not know it was exposed there. AFAICS there's only one other package already doing that (`dictd-wordnet`) but using `substituteInPlace` instead of `sed` will fail in case a match fails (and supports  "+" appearing in SRI hashes without doing that by hand) .
I am unable to make this new `nixpkgs-vet` linter work locally, apparently because I use a shallow git clone, so hope this will pass now.
