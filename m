From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vento Treesitter grammar crashes Neovim
Date: Wed, 02 Oct 2024 23:00:31 +0000
Message-ID: <345923.c2389905697@nixpkgs.nixlore.dev>
In-Reply-To: <345923@nixpkgs.nixlore.dev>
References: <345923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345923#issuecomment-2389905697
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what neovim

From nixpkgs

```console
$ nvim --version
NVIM v0.10.1
Build type: Release
LuaJIT 2.1.1713773202
Run "nvim -V1 -v" for more info
```

>  what nixpkgs

From the `nixos-unstable` branch
```console
$ nixos-version --revision
06cf0e1da4208d3766d898b7fdab6513366d45b9
```

> Does it crash with regex-based syntax or the grammar you install ?

This is said in the title of the issue: the treesitter grammar

> how ?

As I said

> Neovim crashes with no errors in the log

`:messages` also has no output, and `gdb` doesn't seem to be able to get a backtrace either. Only an error code of 0123

This can be reproduced locally with `nix run github:getchoo/getchvim -- /path/to/the/file/above.vto` (which uses a different revision of nixpkgs than my system at 28b5b8af91ffd2623e995e20aee56510db49001a, but demonstrates the same behavior)
