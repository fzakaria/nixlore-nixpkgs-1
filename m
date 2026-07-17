From: "TheKK" <TheKK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.mingwW64.abseil-cpp` and `pkgsCross.mingw32.abseil-cpp`
Date: Fri, 17 Jul 2026 11:40:44 +0000
Message-ID: <338152.c5002883275@nixpkgs.nixlore.dev>
In-Reply-To: <338152@nixpkgs.nixlore.dev>
References: <338152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338152#issuecomment-5002883275
X-GitHub-Login: TheKK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
nix-repl> lib.version
"26.05.20260716.e4f72d0"
```
I think I get it now: there are multiple thread models mingw could pick for its toolchain
```nix
nix-repl> pkgsCross.mingwW64.threads.model
"mcf"

nix-repl> pkgsCross.mingw32.threads.model
"mcf"
```
You could also check it by running GCC
```bash
> x86_64-w64-mingw32-g++ -v 2>&1 | grep "Thread model"
Thread model: mcf
```
And `<pthread.h>` only exists when the thread model of toolchain is `posix`, which violates the assumption abseil made, "mingw always has <pthread.h>". I believe this issue should be fixed in abseil.
