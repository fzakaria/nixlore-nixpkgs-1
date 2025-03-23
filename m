From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: generate static executables when isStatic
Date: Sun, 23 Mar 2025 10:42:16 +0000
Message-ID: <390021.c2746139853@nixpkgs.nixlore.dev>
In-Reply-To: <390021@nixpkgs.nixlore.dev>
References: <390021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390021#issuecomment-2746139853
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The primary consequence of this is that libgcc_s.so is not built,

Hm, maybe that's not the thing we need. Looking at pkgsStatic on linux:

```
% find $(nix-build -A stdenv.cc.cc.lib) | grep libgcc
/nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib/libgcc_s.so
/nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib/libgcc_s.so.1
```

but on pkgsStatic:

```
% find $(nix-build -A pkgsStatic.stdenv.cc.cc.lib) | grep libgcc
```

Nothing.

So we're not building libgcc_s.so on linux either.
