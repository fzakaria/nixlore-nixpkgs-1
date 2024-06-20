From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.25.0 -> 1.26.0
Date: Thu, 20 Jun 2024 18:58:39 +0000
Message-ID: <317826.c2181340259@nixpkgs.nixlore.dev>
In-Reply-To: <317826@nixpkgs.nixlore.dev>
References: <317826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317826#issuecomment-2181340259
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, I just didn't have time to post the log yesterday. Qtbase is failing when I overlay libinput from this fork https://gist.github.com/Janik-Haag/eadb2bc3acf8cd8b20c0fb613a82c641
> 
> This is the overlay I'm using:
> 
> ```nix
>       (final: prev: {
>         libinput = (import sources.libinput { }).libinput;
>       })
> ```
> 
> sources.libinput gets pulled from https://github.com/trofi/nixpkgs/tree/libinput-update

`import sources.libinput { }` is a `nixpkgs` instantiation, yes? If `source` is a `nixpkgs` instantiation then you are mixing all the packages from two nixpkgs versions. That will cause library collisions in it's worst form: https://trofi.github.io/posts/248-how-do-shared-library-collisions-break.html. Specifically `qt5.qtbase` will use host's dependencies that don't use `libinput` including `glibc` and overlay's dependencies that use `libinput`.

It could work if you did a (untested) `libinput = prev.callPackage "${sources.libinput}/pkgs/development/libraries/libinput/default.nix" { }` in a single file from the overlay source (not the `nixpkgs` instance).

For example both the below this does work for be in `x86_64-linux`:
```
$ nix build --no-link github:NixOS/nixpkgs/pull/317826/head#qt5.qtbase
$ nix build --no-link github:NixOS/nixpkgs/pull/317826/merge#qt5.qtbase
```
