From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Sun, 15 Sep 2024 07:05:27 +0000
Message-ID: <341980.rc1759980282@nixpkgs.nixlore.dev>
In-Reply-To: <341980.patch.c2ec21099379@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.patch.c2ec21099379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1759980282
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -112,14 +109,24 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://getmonero.org/";
>      license = lib.licenses.bsd3;
> -    platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [ rnhmjoj ];
> +
> +    # linux is known to work fully.
> +    # macOS/ARM has a working `monerod` (at least), but `monero-wallet-cli` segfaults on start after entering the wallet password.
> +    platforms = with lib.platforms; darwin ++ linux;

If the wallet is unusable it's probably better to just mark monero as broken: I don't see the point of distributing a half broken program.

Is this only for aarch64-darwin or also x86_64-darwin? I believe at some point it was tested and used to work on the latter.
