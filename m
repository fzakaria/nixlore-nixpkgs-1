From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Sun, 15 Sep 2024 07:59:16 +0000
Message-ID: <341980.rc1759989460@nixpkgs.nixlore.dev>
In-Reply-To: <341980.rc1759980282@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.rc1759980282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1759989460
X-GitHub-Login: philipmw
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

Yes, the package in master now does not build on my M1.

Now it builds and the `monerod` daemon appears to work: it reads my existing datadir and syncs. But the wallet binary segfaults on startup.

Tangentially, the *Homebrew* version (also 0.18.3.4) also segfaults, but on exit, so at least I am able to operate the wallet. But there is something going on that's probably not specific to Nixpkgs.
