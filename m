From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzmq: fix build
Date: Sat, 14 Sep 2024 23:00:29 +0000
Message-ID: <341813.c2351206514@nixpkgs.nixlore.dev>
In-Reply-To: <341813@nixpkgs.nixlore.dev>
References: <341813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341813#issuecomment-2351206514
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idiotic Darwin and its full path for the needed libraries:

```
$ otool -L result/lib/python3.12/site-packages/zmq/backend/cython/_zmq.cpython-312-darwin.so
result/lib/python3.12/site-packages/zmq/backend/cython/_zmq.cpython-312-darwin.so:
        /nix/store/lr8xrdglvzhp0rsykrpl4bhs5d5pxs2l-zeromq-4.3.5/lib/libzmq.5.dylib (compatibility version 5.0.0, current version 5.2.5)
        /nix/store/wkn35lg99z83sf9x4qwncx0vyzx6r716-libsodium-1.0.20/lib/libsodium.26.dylib (compatibility version 29.0.0, current version 29.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```

I completely forgot about that when testing #338064 just on Darwin, and `libsodium` was already present in `buildInputs`.

But now I think there must be a better solution that adding now `libsodium` to every `zeromq` dependency. Shouldn't it be propagated automatically if we add `libsodium` to `propagatedBuildInputs`?

I'll need to find a way to setup a Linux testing env.
