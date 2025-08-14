From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Thu, 14 Aug 2025 14:06:11 +0000
Message-ID: <425555.rc2276742426@nixpkgs.nixlore.dev>
In-Reply-To: <425555.patch.de548f7dae1f@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev> <425555.patch.de548f7dae1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#discussion_r2276742426
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -70,6 +82,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        in
> +        builtins.concatStringsSep "\n" (builtins.map script builderKeys);
> +    in
> +    ''
> +      pushd $(mktemp -d)
> +      export GNUPGHOME=$PWD/gnupg
> +      mkdir -m 700 -p $GNUPGHOME
> +      gpg --no-autostart --import ${publicKeys}/builder-keys/*

Perhaps add `--batch` here too for good measure.
