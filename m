From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Wed, 23 Jul 2025 09:17:11 +0000
Message-ID: <397611.c3106672352@nixpkgs.nixlore.dev>
In-Reply-To: <397611@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#issuecomment-3106672352
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke at least the `glasgow` package, maybe also `openroad` (didn't bisect that one). Bisect of `glasgow`:
```
5c40143e100d6b47dc03e6ce003ba256b0784520 is the first bad commit
commit 5c40143e100d6b47dc03e6ce003ba256b0784520 (HEAD)
Author: Gaetan Lepage <gaetan@glepage.com>
Date:   Thu Apr 10 10:00:03 2025 +0200

    yosys: 0.51 -> 0.54
    
    Diff:
    https://github.com/YosysHQ/yosys/compare/refs/tags/v0.51...refs/tags/v0.54
    
    Changelog: https://github.com/YosysHQ/yosys/releases/tag/v0.54

 pkgs/by-name/yo/yosys/fix-clang-build.patch | 14 ++++---
 pkgs/by-name/yo/yosys/package.nix           | 35 ++++++------------
 2 files changed, 19 insertions(+), 30 deletions(-)
```
```
git bisect start
# status: waiting for both good and bad commits
# good: [5c8499934295dd5b0ad89472f9f6b91a773d8643] ocamlPackages.gen_js_api: 1.1.4 -> 1.1.5
git bisect good 5c8499934295dd5b0ad89472f9f6b91a773d8643
# status: waiting for bad commit, 1 good commit known
# bad: [c1bdb17d00d772ffe08b78e9912d13b5700ae170] bootc: 1.1.2 -> 1.4.0; follow upstream redirect (#424643)
git bisect bad c1bdb17d00d772ffe08b78e9912d13b5700ae170
# bad: [3b5f1a4b7bfefd0a2aaa74a27d67e7ab42cd1c62] python3Packages.google-cloud-dataproc: 5.20.0 -> 5.21.0 (#422781)
git bisect bad 3b5f1a4b7bfefd0a2aaa74a27d67e7ab42cd1c62
# good: [940d0c87309bdb0ac24aaff1d116d65cdcf3217c] keymapper: 4.12.1 -> 4.12.2 (#420995)
git bisect good 940d0c87309bdb0ac24aaff1d116d65cdcf3217c
# bad: [0bbef13b67e67375d5377e17c00338ba13a4169e]  firefox-{devedition,beta}-unwrapped: 141.0b5 -> 141.0b8  (#424122)
git bisect bad 0bbef13b67e67375d5377e17c00338ba13a4169e
# bad: [7ccf79b43b5db3ae2e2e9cf8a2ca27155976205c] terraform-providers.pocketid: init at 0.1.2
git bisect bad 7ccf79b43b5db3ae2e2e9cf8a2ca27155976205c
# bad: [5a552832ae1b16c45ba62e368989e08874312574] phrase-cli: 2.42.0 -> 2.42.2 (#421244)
git bisect bad 5a552832ae1b16c45ba62e368989e08874312574
# good: [d4c73df9ed7fae6fbb0659f4241c7f99feb267f2] dezoomify-rs: 2.13.0 -> 2.15.0 (#423739)
git bisect good d4c73df9ed7fae6fbb0659f4241c7f99feb267f2
# bad: [9ef9c482e3e641d7d407d84d584fed7dcf05613b] ddns-go: 6.10.0 -> 6.11.2 (#420129)
git bisect bad 9ef9c482e3e641d7d407d84d584fed7dcf05613b
# bad: [6763e4da84d85e2b08baf05adc44ff85bf556522] remnote: 1.19.35 -> 1.19.56 (#423753)
git bisect bad 6763e4da84d85e2b08baf05adc44ff85bf556522
# good: [0404e655b5d42258c7fc20b2fd29a962b4ca9fbd] duckduckgo-search: 8.0.4 -> 8.1.1 (#423546)
git bisect good 0404e655b5d42258c7fc20b2fd29a962b4ca9fbd
# bad: [8e95c8ab6ab75c7ff5ca73d7fc184e7514b493d0] yosys*: cleanup, update (#397611)
git bisect bad 8e95c8ab6ab75c7ff5ca73d7fc184e7514b493d0
# good: [4d18d2d1ce3ab662c9d6214d6f4f5e6e0c9ac7db] yosys: cleanup
git bisect good 4d18d2d1ce3ab662c9d6214d6f4f5e6e0c9ac7db
# bad: [5c40143e100d6b47dc03e6ce003ba256b0784520] yosys: 0.51 -> 0.54
git bisect bad 5c40143e100d6b47dc03e6ce003ba256b0784520
# first bad commit: [5c40143e100d6b47dc03e6ce003ba256b0784520] yosys: 0.51 -> 0.54
```
