From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Mon, 22 Sep 2025 20:23:13 +0000
Message-ID: <330457.rc2370217509@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r2370217509
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/verify.nix b/pkgs/build-support/fetchgit/verify.nix
> @@ -0,0 +1,89 @@
> [...]
> +    # split gpg keys from ssh keys
> +    keysPartitioned = lib.partition (k: k.type == "gpg") publicKeys;
> +    gpgKeys = lib.catAttrs "key" keysPartitioned.right;
> +    sshKeys = keysPartitioned.wrong;
> +    # create a keyring containing gpgKeys
> +    gpgKeyring = runCommand "gpgKeyring" { buildInputs = [ gnupg ]; } ''
> +      gpg --homedir /build --no-default-keyring --keyring $out --fingerprint    # create empty keyring at $out
> +      for KEY in ${lib.concatStringsSep " " gpgKeys}

`gpgKeys` is going to be a list of store paths, so I think this should be `lib.escapeShellArgs gpgKeys`.
