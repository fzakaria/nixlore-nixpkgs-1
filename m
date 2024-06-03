From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix installing gdb scripts
Date: Mon, 03 Jun 2024 19:29:52 +0000
Message-ID: <310856.c2145962431@nixpkgs.nixlore.dev>
In-Reply-To: <310856@nixpkgs.nixlore.dev>
References: <310856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310856#issuecomment-2145962431
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `XDG_DATA_DIRS` indeed currently appears to not be supported.

```
(gdb) show auto-load 
auto-load gdb-scripts:  Auto-loading of canned sequences of commands scripts is on.
auto-load libthread-db:  Auto-loading of inferior specific libthread_db is on.
auto-load local-gdbinit:  Auto-loading of .gdbinit script from current directory is on.
auto-load python-scripts:  Auto-loading of Python scripts is on.
auto-load safe-path:  List of directories from which it is safe to auto-load files is $debugdir:$datadir/auto-load:/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib.
auto-load scripts-directory:  List of directories from which to load auto-loaded scripts is $debugdir:$datadir/auto-load.
```

I imagined we would just add  `/run/current-system/sw/share/gdb/auto-load` to `--with-auto-load-safe-path` when compiling `gdb` and it would be automatically picked up from  `XDG_DATA_DIRS` when available.

But we could probably still pass the directory to `--with-auto-load-dir` instead of relying on `XDG_DATA_DIRS`. (Possibly also `/usr/share/gdb/auto-load` to work outside of NixOS.)
