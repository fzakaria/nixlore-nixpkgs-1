From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Sun, 24 Mar 2024 08:56:40 +0000
Message-ID: <298561.c2016740260@nixpkgs.nixlore.dev>
In-Reply-To: <298561@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#issuecomment-2016740260
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original branch failed the "pkgs/by-name" check, so I updated the branch.  The failed check reported:

> Attribute `pkgs.libtiff_and_tools` is a new top-level package using `pkgs.callPackage ./pkgs/development/libraries/libtiff/libtiff_and_tools.nix { /* ... */ }`.
> Please define it in pkgs/by-name/li/libtiff_and_tools/package.nix instead.
> See `pkgs/by-name/README.md` for more details.
> Since the second `callPackage` argument is `{ }`, no manual `callPackage` in pkgs/top-level/all-packages.nix is needed anymore.

This is not so easy: `libtiff` and `libtiff_and_tools` share some patch files, so moving them to `pkgs/by-name` would require duplicating those files.  Instead, I followed the [Recommendation for new packages with multiple versions](https://github.com/NixOS/nixpkgs/tree/c95e47775fd13f2ec10014b746a53343c2f0b25f/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions) and added an indirection via `inherit` to the corresponding packages in `all-packages.nix`.  This should satisfy the check.
