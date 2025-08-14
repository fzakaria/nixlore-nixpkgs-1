From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Thu, 14 Aug 2025 14:05:02 +0000
Message-ID: <425555.rc2276739653@nixpkgs.nixlore.dev>
In-Reply-To: <425555.rc2276640259@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev> <425555.rc2276640259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#discussion_r2276739653
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -70,6 +82,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      pushd $(mktemp -d)
> +      export GNUPGHOME=$PWD/gnupg
> +      mkdir -m 700 -p $GNUPGHOME
> +      gpg --no-autostart --import ${publicKeys}/builder-keys/*
> +      ln -s ${checksums} ./SHA256SUMS
> +      ln -s ${signatures} ./SHA256SUMS.asc
> +      ln -s $src ./bitcoin-${finalAttrs.version}.tar.gz
> +      gpg --no-autostart --verify --status-fd 1 SHA256SUMS.asc SHA256SUMS 2>&1 | tee verify.log

      gpg --no-autostart --batch --verify --status-fd 1 SHA256SUMS.asc SHA256SUMS | tee verify.log

should work I think.  We don't need nor want to put `stderr` into the log file.
