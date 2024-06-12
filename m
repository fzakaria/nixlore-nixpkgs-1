From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: collate grammars
Date: Wed, 12 Jun 2024 12:47:18 +0000
Message-ID: <319233.c2162921675@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2162921675
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder what's the trade-off between copying the files into a new store path (less individual runtime dependencies, duplication of files in the store) versus symlinking from the new store path to the existing ones (avoids duplication of files in the store, keeps all individual store paths as runtime dependencies).

It wasn't my intention to change this, good catch. Considering `withAllGrammars` is ~190 MB I think we should avoid duplication (although this sort of thing should be optimized away by `nix store optimise`?).

```text
4.3M   ┌── ocaml_interface.so│█                                          │   2%
4.8M   ├── tlaplus.so        │██                                         │   3%
4.8M   ├── ocaml.so          │██                                         │   3%
5.0M   ├── slang.so          │██                                         │   3%
5.4M   ├── c_sharp.so        │██                                         │   3%
5.4M   ├── julia.so          │██                                         │   3%
7.3M   ├── objc.so           │██                                         │   4%
8.7M   ├── nim.so            │██                                         │   5%
 11M   ├── gnuplot.so        │███                                        │   6%
 17M   ├── verilog.so        │████                                       │   9%
188M ┌─┴ parser              │██████████████████████████████████████████ │ 100%

```

> The startup time should be the same in both cases, I guess, assuming that resolving the symlinks is very cheap.

There's no measurable performance impact, as far as I can tell. 

I've changed `cp` to `ln -s` for consistency with `grammarToPlugin`.

https://github.com/NixOS/nixpkgs/blob/2b32fd65a31d54e9858734ad488df2a6434b4e8a/pkgs/applications/editors/neovim/utils.nix#L221-L230
