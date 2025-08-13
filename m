From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Wed, 13 Aug 2025 20:53:55 +0000
Message-ID: <425555.rc2274602518@nixpkgs.nixlore.dev>
In-Reply-To: <425555.rc2274585608@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev> <425555.rc2274585608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#discussion_r2274602518
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -70,6 +82,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        hash = "sha256-s05cRmZ9aoPdSZTaz6D6qmVwX6OprqxynPn5vZQ7bbw=";
> +      };
> +
> +      verifyBuilderKeys =
> +        let
> +          script = publicKey: ''
> +            echo "Checking if public key ${publicKey} signed the checksum file..."
> +            grep "KEY_CONSIDERED ${publicKey}" verify.log > /dev/null

Maybe even "^[GNUPG:] VALIDSIG ${publicKey}" in case someone tries to get coy and decides to try and somehow use "VALIDSIG" in their email address.
