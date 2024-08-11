From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lspce-module: 1.1.0-unstable-2024-07-14 -> 1.1.0-unstable-2024-08-04
Date: Sun, 11 Aug 2024 19:02:53 +0000
Message-ID: <332629.c2282857303@nixpkgs.nixlore.dev>
In-Reply-To: <332629@nixpkgs.nixlore.dev>
References: <332629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332629#issuecomment-2282857303
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Not being useful outside lspce-elisp" does not look like a sufficient motivation to avoid the detachment.

I am not convinced and I still think top-level packages should be useful on it own.

>     * it is a good thing to override `lspce-module`
>       
>       * because it should not be a mere implementation detail - a postulate of this PR

Why should it not be a mere implementation detail?  `lspce-module` being only useful inside `lspce` indicates that `lspce-module` is an implementation detail.

Even as an implementation detail, i.e., non top-level, it can still be overridden.  See https://github.com/NixOS/nixpkgs/pull/329709#issue-2428174740

>     * for all intents and purposes, `lspce-module` is a package

Being a package does not mean being a top-level package.

I think `lspce-module` being a package is caused by limitation of current build helpers.  See bellow for more info.  Ideally, it should not be a package and the module written in Rust can be built inside the `melpaBuild` of `lspce` just like how `emacs.pkgs.rime` builds its module (written in C) inside `melpaBuild`.

>     * overridable packages (if not all packages) are usually reachable from top-level
>       * by far this the easiest way of overriding them

With this PR applied, code to override `lspce` looks like

```nix
final: prev: {
  lspce-module = prev.lspce-module.overrideAttrs { ... };
  lspce = prev.lspce.overrideAttrs {
    inherit (final.lspce-module) version src;
  };
}
```

An alternative PR https://github.com/NixOS/nixpkgs/pull/329709 does not treat `lspce-module` as a top-level package.  With that PR applied, code to override `lspce` looks like

```nix
final: prev: {
  lspce = let lspce-module' = prev.lspce.lspce-module.overrideAttrs { ... }; in
    (prev.lspce.override { lspce-module = lspce-module'; }).overrideAttrs (old: {
    inherit (lspce-module') version src;
    passthru = old.passthru // { lspce-module = lspce-module'; }; # optional
  });
}
```

To be honest, I do not think one code is easier than another.  Both of them are not good because users have to know that `lspce` depends on `lspce-module` and have to change **two** places to achieve the goal of overriding **one** package.

I think the real issue is that currently different build helpers (`rustPlatform.buildRustPackage` and `emacs.pkgs.melpaBuild` here) does not compose, meaning you cannot call `stdenv.mkDerivation` only once when building a package using more than one language.  Well, you can if your two languages are C/C++ and something else.  But that is because `stdenv.mkDerivation` supports C/C++.

> 
> (Unfortunately I can't think about packages with the sole purpose of leveraging other single package)

I do find an example supporting my opinion: [vim-clap](https://github.com/NixOS/nixpkgs/blob/ffeda929060e51f730750b75ca2361d66594fbae/pkgs/applications/editors/vim/plugins/vim-clap/default.nix#L32).
