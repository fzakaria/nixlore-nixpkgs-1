From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 14:08:44 +0000
Message-ID: <330589.c2254532593@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254532593
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried `.override`ing `files`?

Parameters added by `lib.extendMkDerivation` is expected to be overridden with `overrideAttrs` (not `override`) likes this

```console
nix-repl> (emacs.pkgs.git-undo.overrideAttrs (old: { files = "foooooo"; })).files
"foooooo"
```

> I just cannot understand why `finalAttrs` contains `files` attribute if it is not `inherit`ed like other names.

Please have a look at `lib.adaptMkDerivation` and `lib.extendMkDerivation`.
