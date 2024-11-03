From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sun, 03 Nov 2024 01:09:16 +0000
Message-ID: <330457.rc1826882335@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1826882335
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -97,5 +112,44 @@ stdenvNoCC.mkDerivation {
>    passthru = {
>      gitRepoUrl = url;
>    };
> -}
> +};
> +keysPartitioned = lib.partition (k: k.type == "gpg") publicKeys;
> +gpgKeyring = runCommand "gpgKeyring" {buildInputs = [gnupg];} ("gpg --no-default-keyring --homedir /build --keyring $out --fingerprint\n" + (lib.concatMapStrings (k: "gpg --homedir /build --no-default-keyring --keyring $out --import ${k.key}\n") keysPartitioned.right));

This code is pretty dense for one line. I'd write this as a couple functions with comments on top and see if the density goes down a bit.
