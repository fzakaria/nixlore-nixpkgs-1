From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Sat, 20 Apr 2024 00:19:28 +0000
Message-ID: <290684.c2067417673@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-2067417673
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried a couple more things:

For a test program that just calls `dlopen("/usr/lib/libicucore.A.dylib")`, I haven't been able to configure the sandbox in such a way that will cause the function to fail.  Even when denying `(subpath "/System")` it still works.

Outside of the sandbox, I can make the test program work with `DYLD_SHARED_REGION=private DYLD_SHARED_CACHE_DIR=$PWD/cache`, if I copy the contents of `/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld/` into `$PWD/cache`.

As long as the cache is accessible, I'm not sure we can limit access to specific libs via the sandbox.

If we block access to the cache, we're going to need at least `libSystem.B.dylib`, which only seems to exist in the cache.

There are a couple of references to that library in nixpkgs:

```
      -change /usr/lib/libSystem.B.dylib ${darwin.Libsystem}/lib/libSystem.B.dylib \
```

```
              libsystem = "${stdenv.cc.libc}/lib/libSystem.B.dylib";
```

but I'm having trouble tracking down a package that actually contains it.  `darwin.Libsystem` for example only has the tbd file, and no dylib.

This might be getting a little off-topic for this particular issue.
