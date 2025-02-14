From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.textual: skip flaky tests also on linux
Date: Fri, 14 Feb 2025 13:42:06 +0000
Message-ID: <382008.c2659372096@nixpkgs.nixlore.dev>
In-Reply-To: <382008@nixpkgs.nixlore.dev>
References: <382008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382008#issuecomment-2659372096
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm I get a different error on aarch64-linux for the first time, probably another python package bump broke it in the last few days (after the staging-next merge), I'll investigate soon.

I'm not sure what was the issue on aarch64-linux (only with `python311Packages.textual`), couldn't reproduce that since. I ran the build 5 times, even with `stress` using all the CPU cores, it's likely not performance related. My naive guess is I did something in tmux while it was running those TUI tests, but I assume the nix builder has some isolation for this.

If we want to be extra safe we can ignore `test_modal_pop_screen`, but I'd try not doing that until it's happening on hydra too.

All other failures are happening on master too.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382008`

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- browsr
- browsr.dist
- harlequin
- harlequin.dist
- isponsorblocktv
- isponsorblocktv.dist

  :white_check_mark: 67 packages built:

- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- frogmouth
- frogmouth.dist
- isd
- isd.dist
- memray
- memray.dist
- mutmut
- mutmut.dist
- oterm
- oterm.dist
- posting
- posting.dist
- python312Packages.manifestoo
- python312Packages.manifestoo.dist
- python312Packages.pytest-textual-snapshot
- python312Packages.pytest-textual-snapshot.dist
- python312Packages.textual
- python312Packages.textual-autocomplete
- python312Packages.textual-autocomplete.dist
- python312Packages.textual-dev
- python312Packages.textual-dev.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.textual-serve
- python312Packages.textual-serve.dist
- python312Packages.textual-slider
- python312Packages.textual-slider.dist
- python312Packages.textual-textarea
- python312Packages.textual-textarea.dist
- python312Packages.textual-universal-directorytree
- python312Packages.textual-universal-directorytree.dist
- python312Packages.textual.dist
- python313Packages.manifestoo
- python313Packages.manifestoo.dist
- python313Packages.pytest-textual-snapshot
- python313Packages.pytest-textual-snapshot.dist
- python313Packages.textual
- python313Packages.textual-dev
- python313Packages.textual-dev.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-serve
- python313Packages.textual-serve.dist
- python313Packages.textual-slider
- python313Packages.textual-slider.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.textual-universal-directorytree
- python313Packages.textual-universal-directorytree.dist
- python313Packages.textual.dist
- rich-cli
- rich-cli.dist
- smassh
- smassh.dist
- streamcontroller
- tftui
- tftui.dist
- toolong
- toolong.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist
