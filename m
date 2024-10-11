From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Fri, 11 Oct 2024 16:17:07 +0000
Message-ID: <341980.rc1797176501@nixpkgs.nixlore.dev>
In-Reply-To: <341980.rc1797145697@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.rc1797145697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1797176501
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -111,14 +110,28 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    platforms = with lib.platforms; linux;
> +
> +    # macOS/ARM has a working `monerod` (at least), but `monero-wallet-cli`
> +    # segfaults on start after entering the wallet password, when built in release mode.
> +    # Building the same revision in debug mode to root-cause the above problem doesn't work
> +    # because of https://github.com/monero-project/monero/issues/9486
> +    badPlatforms = [ "aarch64-darwin" ];

@philipmw only now I noticed, that you change from `platforms.all` to `platforms.linux`

I think the best would be to change to `platform.unix` for both monero-cli and monero-gui - can you please send a PR to set this?
