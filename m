From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd wrapper script breaks clangd for ARM by adding unwanted x86_64 include paths
Date: Thu, 24 Oct 2024 20:48:35 +0000
Message-ID: <348791.c2436311781@nixpkgs.nixlore.dev>
In-Reply-To: <348791@nixpkgs.nixlore.dev>
References: <348791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348791#issuecomment-2436311781
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `CPATH` and `CPLUS_INCLUDE_PATH` in the wrapper script is definitely wrong, see a comment from a `clangd` dev: https://github.com/clangd/clangd/issues/2181#issuecomment-2421069346

`clangd` has some default include paths it uses and if a query driver is queried, those default paths are replaced by what is retrieved from the query driver.

In contrast to this, the include paths from the above variables are always added, which is wrong. The variables can't be used for the intended purpose.

After reducing the wrapper script to just this:
```
#!/bin/sh

exec -a "$0" @unwrapped@/bin/$(basename $0) "$@"
```

Everything now works correctly.
