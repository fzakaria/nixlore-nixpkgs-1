From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslang: add dev and lib outputs to prevent cross comp issues
Date: Mon, 05 Aug 2024 21:54:13 +0000
Message-ID: <330065.c2269985502@nixpkgs.nixlore.dev>
In-Reply-To: <330065@nixpkgs.nixlore.dev>
References: <330065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330065#issuecomment-2269985502
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly at least on `x86_64-linux` `pkgsLLVM.glslang` seems to fail just the same in `staging`:

```
$ nix build --no-link -f. pkgsLLVM.glslang
...
evaling implicit 'postFixup' string hook
ln: failed to create symbolic link '/nix/store/hba5r0m6aj1bc29rclfg9xvssaqd4ah1-glslang-x86_64-unknown-linux-gnu-14.3.0-dev/bin/glslangValidator': No such file or directory
```
