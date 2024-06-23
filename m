From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Sun, 23 Jun 2024 04:26:00 +0000
Message-ID: <320432.c2184502339@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2184502339
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It says `-lLLVM-18` which should be good enough.

the error message says
```
 referenced by /build/rustc-1.78.0-src/build/aarch64-unknown-linux-gnu/stage0-rustc/aarch64-unknown-linux-gnu/release/deps/librustc_driver-a6b5571fae8e1338.so
```
which leads me to believe that `librustc_driver-a6b5571fae8e1338.so` is not being linked to `libLLVM-18`. the command from the error log is regarding linking `rustc_main-5161dd2ebf9e4720` not `librustc_driver-a6b5571fae8e1338.so`
