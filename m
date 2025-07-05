From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lightning-terminal: init `updateScript`
Date: Sat, 05 Jul 2025 20:32:03 +0000
Message-ID: <422751.rc2187683533@nixpkgs.nixlore.dev>
In-Reply-To: <422751.patch.ad63ad7005af@nixpkgs.nixlore.dev>
References: <422751@nixpkgs.nixlore.dev> <422751.patch.ad63ad7005af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422751#discussion_r2187683533
X-GitHub-Login: starius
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

Linter fails here.
Can we use `. ${stdenv}/setup` instead?
