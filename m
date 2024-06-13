From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs cross compiling for raspberry pi armv6l
Date: Thu, 13 Jun 2024 17:11:21 +0000
Message-ID: <319036.c2166343485@nixpkgs.nixlore.dev>
In-Reply-To: <319036@nixpkgs.nixlore.dev>
References: <319036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319036#issuecomment-2166343485
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hacked around this problem:

```nix
    preBuild = lib.optionalString isCross ''
      mkdir deps/v8/gnu
      touch deps/v8/gnu/stubs-32.h
    '';
```

This actually seems to work!

But now I run into a new Problem:

```
/nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: /build/node-v20.12.2/out/Release/obj.host/deps/simdutf/libsimdutf.a: error adding symbols: archive has no index; run ranlib to add one
collect2: error: ld returned 1 exit status
```

Has anyone an idea how to fix this?
