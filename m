From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix installing gdb scripts
Date: Sun, 02 Jun 2024 21:51:38 +0000
Message-ID: <310856.r2092611450@nixpkgs.nixlore.dev>
In-Reply-To: <310856@nixpkgs.nixlore.dev>
References: <310856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310856#pullrequestreview-2092611450
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed that the autoloading appears to work:
```ShellSession
$ nix-build -A glib.all
/nix/store/4k353w2ysi94gcag5wx3ba8crxznqgpx-glib-2.80.2-bin
/nix/store/fgx7nhla0mgrv19n43qizn2c05hc8drn-glib-2.80.2
/nix/store/3p955yq4ghysgsz1pd3jfi4skgrix1qi-glib-2.80.2-dev
/nix/store/14ps9azxilxnv3w2q04igww6lwsrgd9x-glib-2.80.2-devdoc
/nix/store/s4p3nifcan2c28m68d72lhrsbasrgikf-glib-2.80.2-debug
$ gdb result-bin/bin/gapplication
GNU gdb (GDB) 14.2
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from result-bin/bin/gapplication...
(No debugging symbols found in result-bin/bin/gapplication)
(gdb) set auto-load safe-path /
(gdb) run
Starting program: /nix/store/4k353w2ysi94gcag5wx3ba8crxznqgpx-glib-2.80.2-bin/bin/gapplication 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libthread_db.so.1".
Usage:

  gapplication COMMAND [ARGS…]

Commands:
  help           Print help
  version        Print version
  list-apps      List applications
  launch         Launch an application
  action         Activate an action
  list-actions   List available actions

Use “gapplication help COMMAND” to get detailed help.

[Inferior 1 (process 1383457) exited normally]
(gdb) info auto-load python-scripts
Loaded  Script                                                                 
Yes     /nix/store/fgx7nhla0mgrv19n43qizn2c05hc8drn-glib-2.80.2/lib/libglib-2.0.so.0.8000.2-gdb.py 
Yes     /nix/store/fgx7nhla0mgrv19n43qizn2c05hc8drn-glib-2.80.2/lib/libgobject-2.0.so.0.8000.2-gdb.py
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
