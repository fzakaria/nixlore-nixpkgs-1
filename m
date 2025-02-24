From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 24 Feb 2025 20:22:19 +0000
Message-ID: <384857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it much more convenient to get a basic setup for the official Nix formatter. The long description has the story:

> A zero-setup [treefmt](https://treefmt.com/) starter to get started using the [official Nix formatter](https://github.com/NixOS/nixfmt).
> - For `nix fmt` to format all Nix files, add this to the `flake.nix` outputs:
>   ```nix
>   formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;
>   ```
> - The same can be done more efficiently with the `treefmt` command, which you can get in `nix-shell`/`nix develop` by extending `mkShell` using
>   ```nix
>   mkShell {
>     packages = [ pkgs.nixfmt-tree ];
>   }
>   ```
>   You can then also use `treefmt` in a pre-commit/pre-push [Git hook](https://git-scm.com/docs/githooks) and `nixfmt` with your editors format-on-save feature.
> - To check formatting in CI, run the following in a checkout of your Git repository:
>   ```
>   treefmt --ci
>   ```
>
> For more flexibility, you can customise this package using
> ```nix
> nixfmt-tree.override {
>   settings = { /* treefmt config */ };
>   runtimePackages = [ /* List any formatters here */ ];
> }
> ```
> Alternatively you can switch to the more fully-featured [treefmt-nix](https://github.com/numtide/treefmt-nix).

This mostly resolves https://github.com/NixOS/nixfmt/issues/273.

## Things done
- [x] Tested using a `flake.nix`
- [x] Wrote a test and ran it successfully using `nix-build -A nixfmt-tree.tests

---

This work is funded by [Antithesis](https://antithesis.com/) and [Tweag](https://tweag.io) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/384857
base-commit: 3b5dd2884b6b551270daa05eb329a21f0c025e1b
