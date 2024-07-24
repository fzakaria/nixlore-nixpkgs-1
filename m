From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lspce: make users be able to override it
Date: Wed, 24 Jul 2024 19:56:17 +0000
Message-ID: <329709.c2248792043@nixpkgs.nixlore.dev>
In-Reply-To: <329709@nixpkgs.nixlore.dev>
References: <329709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329709#issuecomment-2248792043
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> given what happened at #324199 and #325517, it is better to top-level it
> 
> (TL;DR - the parameter was overridden by a custom overlay.)

After skimming through most of the [context][1] I [find][2] from links of the PRs you provide, I think that issue is not relevant here.  The issue mentioned in those PRs is that default values of arguments can be changed by `callPackage`.  However, in this PR, the functionality of `callPackages` to fill in arguments is not used because we explicitly pass the argument: `lspce = callPackage ./manual-packages/lspce { lspce-module = callPackage ./manual-packages/lspce/module.nix { }; }`.  So even if some user has an elisp package called `lspce-module`, it does not break anything.

By "top-level it", I assume you mean moving `lspce-module` into `pkgs` and changing  `lspce = callPackage ./manual-packages/lspce { lspce-module = callPackage ./manual-packages/lspce/module.nix { }; }` to `lspce = callPackage ./manual-packages/lspce { inherit (pkgs) lspce-module; }`.  Then I think topleveling it is worse than this PR because `pkgs.lspce-module` can still be changed by an overlay.  Note that, this PR does not have this problem.

> it looks like a convoluted version of what I did before, namely, promoting lspce-module to a top-level package.

I do not think this PR is like topleveling `lspce-module`.

However, I do agree that `override` ing it is a bit convoluted.  I think making `melpaBuild` (and `elpaBuild` and `trivialBuild` ) understand the `finalAttrs` pattern can help.  I think it is doable and will create a PR later.

After that, we can override `lspce` like this.  Does this look better to you?

```nix
pkgs.emacs.pkgs.lspce.overrideAttrs (old: {
  lspce-module = old.lspce-module.overrideAttrs (old': {
    version = ...;
    src = ...;
  });
})
```

[1]: https://github.com/NixOS/nixpkgs/pull/325242#issuecomment-2212443677
[2]: https://github.com/NixOS/nixpkgs/issues/309892
