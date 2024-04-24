From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] junest: init at 7.4.8
Date: Wed, 24 Apr 2024 07:10:41 +0000
Message-ID: <305418.r2018971216@nixpkgs.nixlore.dev>
In-Reply-To: <305418@nixpkgs.nixlore.dev>
References: <305418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305418#pullrequestreview-2018971216
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Commit messages

Make sure your commits follow the conventions for nixpkgs, https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

In this case, you'll want your commits squashed to 1 with the same 1st line as your pr title, `junest: init at 7.4.8`

### nixpkgs-review

Just because PRs often take a while to get to, I recommend running [nixpkgs-review](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#tested-compilation-of-all-pkgs-that-depend-on-this-change-using-nixpkgs-review) yourself - other people can always verify themselves later as they please.

In this case, running it gives me this output:

Result of `nixpkgs-review pr 305418` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

This indicates that this PR isn't actually adding the package as expected


### Directory structure

With this derivation defined where it is, you'd need an entry in [this file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L9477) to expose the package.

_But_, I'm sure someone will correct me if I'm wrong, my understanding is that _most_ new packages should go in `pkgs/by-name/`, so this derivation would go in `pkgs/by-name/ju/junest/package.nix`

With the file there, you don't need to add an entry to a `top-level` file, it'll get picked up automagically

This new(er) structure comes from [RFC 140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md)


###  Building and testing

Once your package is exposed, from your local nixpkgs, you can run `nix build .#junest`, which will create a `results` directory. In this case there should be `out/bin/junest` and the other dirs that exist

You / we'll be wanting to test that output to ensure everything works as expected.

You will find that currently there are some issues with how things are structured when you try to build/test
