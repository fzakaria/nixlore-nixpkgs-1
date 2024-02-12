From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: urbackup-client usage
Date: Mon, 12 Feb 2024 16:27:05 +0000
Message-ID: <277101.c1939080431@nixpkgs.nixlore.dev>
In-Reply-To: <277101@nixpkgs.nixlore.dev>
References: <277101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277101#issuecomment-1939080431
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mgttlinger The binary uses the `VARDIR` macro (e.g. `#define PWFILE VARDIR "/urbackup/pw.txt"`) for the path to the `/var` dir. That directory is set at compile-time in the `Makefile.am` line 37 with `-DVARDIR='"$(localstatedir)"'`.

Additionally, two other macros are set: `-DSYSCONFDIR='"$(sysconfdir)"' -DDATADIR='"$(datadir)"'`. These can be overwritten by providing the following `configureFlags`:

```
--localstatedir=/var
--sysconfdir=/etc
--datadir=...
```

I'm not quite sure if the overwrites for the last two are relevant, just wanted to mention them here. 

I have tried creating an overlay and supplying the `--localstatedir=/var` flag, however when trying to build, `make` raises an error:
```
...
make[2]: Entering directory '/build/source'
mkdir -p "/var/urbackup"
 /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin/mkdir -p '/nix/store/wf2x9brh0582gsj2ix3hsnr30rac3mxc-urbackup-client-2.5.24/bin'
mkdir: cannot create directory '/var': Permission denied
make[2]: *** [Makefile:6052: install-exec-local] Error 1
make[2]: *** Waiting for unfinished jobs....
  /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin/install -c urbackupclientctl blockalign urbackupclientgui '/nix/store/wf2x9brh0582gsj2ix3hsnr3>
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:5492: install-am] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:5182: install-recursive] Error 1
```

The `install` target of the `Makefile.in` has a `mkdir -p "$(DESTDIR)$(localstatedir)/urbackup` directive, so this could be the issue. Some packages have patches to prevent the directories in `/var` from being created. But I don't know what the best way of solving this issue is since the directories have to be created.
