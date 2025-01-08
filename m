From: "philippmd" <philippmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DuckDB Extensions
Date: Wed, 08 Jan 2025 15:20:19 +0000
Message-ID: <370630.c2577937998@nixpkgs.nixlore.dev>
In-Reply-To: <370630@nixpkgs.nixlore.dev>
References: <370630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370630#issuecomment-2577937998
X-GitHub-Login: philippmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I forgot about extension signing so you're right - that won't be possible.

For now I took your command and created an overlay:
```
  nixpkgs.overlays = [
    (final: prev: {
      duckdb = prev.duckdb.overrideAttrs (oldAttrs: {
        postInstall = oldAttrs.postInstall or "" + ''
          install_name_tool -change $(otool -L $out/bin/duckdb | awk '/libc\+\+/{ print $1 }') /usr/lib/libc++.1.dylib $out/bin/duckdb
        '';
      });
    })
  ];
```

is that how to do things in `nix`? :)
