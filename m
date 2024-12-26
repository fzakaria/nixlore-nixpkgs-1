From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hashlink
Date: Thu, 26 Dec 2024 01:56:25 +0000
Message-ID: <368216.c2562069968@nixpkgs.nixlore.dev>
In-Reply-To: <368216@nixpkgs.nixlore.dev>
References: <368216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368216#issuecomment-2562069968
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has the above patch been tested on MacOS? From a quick glance it could break some stuff...

I built it on x64 darwin and checked the shared lib with otool -- the current version leaves shared lib without the full path in the name, the diff I posted fixes it.
```
$ otool -D result/lib/libhl.1.14.0.dylib
result/lib/libhl.1.14.0.dylib:
/nix/store/pdf3mvslp84fdfvzzj7xdsd424z9apkr-hashlink-1.14/lib/libhl.1.dylib
$ ./result/bin/hl -h
HL/JIT 1.14.0 (c)2015-2023 Haxe Foundation
  Usage : hl [--debug <port>] [--debug-wait] <file>
```
```
$ otool -h
...
        -D print shared library id name
```
