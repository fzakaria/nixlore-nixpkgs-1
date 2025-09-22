From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Mon, 22 Sep 2025 20:50:29 +0000
Message-ID: <330457.rc2370274797@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r2370274797
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/verify.nix b/pkgs/build-support/fetchgit/verify.nix
> @@ -0,0 +1,89 @@
> [...]
> +    leaveDotGit,
> +    fetchresult,
> +  }:
> +  let
> +    # split gpg keys from ssh keys
> +    keysPartitioned = lib.partition (k: k.type == "gpg") publicKeys;
> +    gpgKeys = lib.catAttrs "key" keysPartitioned.right;
> +    sshKeys = keysPartitioned.wrong;

I think these are confusingly inconsistent:

- `gpgKeys` is a list of store paths, where the paths are the result of the derivations in the `keys` attribute of the given `publicKeys` attrsets.
- `sshKeys` is a list of attrsets, with keys stored as strings in the `key` attribute of each attrset.

To fix this, I think (a) there should be different names for values that are expected to be paths versus strings, e.g. use `key` in SSH keys and `keypath` in GPG keys, and (b) the values in `gpgKeys` shouldn't be broken out until they're used, as with `sshKeys`, or `sshKeys` should be renamed to something that's clearly different like `sshKeyAttrs`.
