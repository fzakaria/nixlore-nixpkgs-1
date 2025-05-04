From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.cli.toGNUCommandLine: incorrect/inconsistent behavior
Date: Sun, 04 May 2025 18:51:28 +0000
Message-ID: <404121.c2849364618@nixpkgs.nixlore.dev>
In-Reply-To: <404121@nixpkgs.nixlore.dev>
References: <404121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404121#issuecomment-2849364618
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some extra stuff:

Many programs, such as GNU `sed`, with its `--in-place` option, support optional option arguments and rely on an equal sign (`=`) to determine whether an optional argument has been passed. For example,`--in-place=.bak` will create a backup file, meanwhile  `--in-place .bak` won't (`.bak` will instead be interpreted as a positional argument).
In the current implementation of `toGNUCommandLine`, option arguments are separate list elements by default. So, I think it makes sense for `toGNUCommandLine` to always just use the `=` form for passing non-boolean values, to align with the de facto way that programs parse GNU-style options.

```
nix-repl> lib.cli.toGNUCommandLine {} {in-place = ".bak";}
[
  "--in-place"
  ".bak"
]
```

For short options, the same could be done by just attaching the value to the option, e.g. `-i.bak`.
