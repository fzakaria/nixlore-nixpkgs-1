From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Thu, 20 Mar 2025 19:41:07 +0000
Message-ID: <368929.c2741494242@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2741494242
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I just needed to use nixpkgs-unstable instead of nixpkgs:
```sh
nix-build -E 'with import <nixpkgs-unstable> {}; callPackage ./default.nix {}'
...
glalby/glalby.go:36:10: cannot define new methods on non-local type RustBuffer
```
Upstream noticed this error too, it's due to a golang update: https://github.com/getAlby/ldk-node-go/issues/28

~~I tried pinning go 1.23, which fixed the build errors for the ldk-node-go and breez-go submodules. But the same error is thrown by the glably-go submodule even with go 1.23 pinned. They probably won't fix that submodule since it's scheduled to be removed.~~ the precompiled submodules are already removed in master. Even with that and go 1.23 pinned, I'm still hitting the RustBuffer build error with ldk-node-go.

So I think this package is blocked until albyhub 1.16 ships.

- [x] [fix merged upstream](https://github.com/getAlby/ldk-node-go/issues/28) for `cannot define new methods on non-local type RustBuffer`
- [x] [removal of unsupported submodules](https://github.com/getAlby/glalby/issues/18) breez/glalby-go
- [x] define a [license for ldk-node-go](https://github.com/getAlby/ldk-node-go/issues/27) (this is non-blocking, but would be really nice to have)
