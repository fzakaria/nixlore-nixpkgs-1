From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use custom toolchain in maturinBuildhook nor override pgksHostTarget
Date: Mon, 25 Mar 2024 07:10:32 +0000
Message-ID: <298859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298859
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The following override no longer works:

```nix
nativeBuildInputs = with (makeRustPlatform { inherit cargo rustc; }); [
  ...
  (maturinBuildHook.override { pkgsHostTarget = { inherit maturin cargo rustc; }; })
];
```
(Complete example: https://github.com/vlaci/lzallright/blob/e5ec79a854902eda600529c54be298b76da2d8cf/lzallright.nix#L92)

This happens since https://github.com/NixOS/nixpkgs/commit/72e550dbcc437cef869a0c9bcaf79485b73b9e1e

The underlying problem is that `maturinBuildHook` does not use the rust version passed to `makeRustPlatform` but from `pkgsHostTarget`. I until recently could bypass this issue by using the above pattern.

Now I receive the following error:

```
        error: function 'anonymous lambda' called with unexpected argument 'pkgsHostTarget'

       at /nix/store/1j3fh7fkb0gy13jbpfsvylpxqpwn2fxp-source/pkgs/build-support/rust/hooks/default.nix:1:1:

            1| { buildPackages
             | ^
            2| , callPackage
```

### Expected behavior

I'd like to use my toolchain in `maturinBuildHook`. 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298859
