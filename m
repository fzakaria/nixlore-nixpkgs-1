From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2024.03.1 -> 2024.04
Date: Mon, 24 Jun 2024 19:03:25 +0000
Message-ID: <322078.c2187220233@nixpkgs.nixlore.dev>
In-Reply-To: <322078@nixpkgs.nixlore.dev>
References: <322078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322078#issuecomment-2187220233
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it builds, but crashes on start

```
/nix/store/b5hixj0qi5jrnx16g4kyzh5qc2dfkivv-luajit-2.1.1713773202/bin/luajit: error loading module 'libs/libkoreader-xtext' from file './libs/libkoreader-xtext.so':
        libstdc++.so.6: cannot open shared object file: No such file or directory
```

Looks like it can be fixed by adding stdenv.cc.cc.lib to the wrapper, runs here with that change.

```
lib.makeLibraryPath [ gtk3-x11 SDL2 glib stdenv.cc.cc.lib ]
```
