From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: init at 2025.2
Date: Sun, 29 Dec 2024 01:21:18 +0000
Message-ID: <358202.c2564576685@nixpkgs.nixlore.dev>
In-Reply-To: <358202@nixpkgs.nixlore.dev>
References: <358202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358202#issuecomment-2564576685
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting some "undefined reference" errors for Slang-internal symbols on Linux (while darwin is working fine), not sure yet what's up with that...

Edit: seems to be related to these:

```
shader-slang> /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ar: source/compiler-core/CMakeFiles/compiler-core.dir/Release/slang-artifact-associated-impl.cpp.o: plugin needed to handle lto object
shader-slang> /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ranlib: Release/lib/libcompiler-core.a(slang-artifact-associated-impl.cpp.o): plugin needed to handle lto object
```

Edit 2: fixed by using `gcc-{ar,nm,ranlib}`, also see https://stackoverflow.com/a/48815662
