From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Wed, 13 Aug 2025 20:46:29 +0000
Message-ID: <425555.rc2274588769@nixpkgs.nixlore.dev>
In-Reply-To: <425555.patch.de548f7dae1f@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev> <425555.patch.de548f7dae1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#discussion_r2274588769
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -23,6 +24,16 @@
>    withGui,
>    withWallet ? true,
>    enableTracing ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isStatic,
> +  gnupg,
> +  # Signatures from the following GPG public keys checked during verification of the source code.
> +  # The list can be found at https://github.com/bitcoin-core/guix.sigs/tree/main/builder-keys
> +  builderKeys ? [
> +    "152812300785C96444D3334D17565732E08E5E41" # achow101.gpg

I really like your use of key IDs here!
