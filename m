From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Sun, 15 Sep 2024 20:40:36 +0000
Message-ID: <341980.rc1760322495@nixpkgs.nixlore.dev>
In-Reply-To: <341980.rc1759980282@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.rc1759980282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1760322495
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

Today I started running into the same error I ran into yesterday - and I can't remember how I got around it yesterday.

Now monero doesn't build on my mac at all, whether I am building through Nixpkgs or directly with Homebrew dependencies.

I opened a report upstream: https://github.com/monero-project/monero/issues/9486

I will close this PR for now til I (re)figure out how to build this package on my Mac.
