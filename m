From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Wed, 10 Jul 2024 17:40:33 +0000
Message-ID: <262131.c2221097623@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-2221097623
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks for your time and input!

>  is this not just extracting debug symbols into a separate file from the looks of it

Yes, I think so (explains why it works without the separate .dSYM files when I built directly on the host), but for whatever reason I can't get it to work otherwise.

> In that case you could also just try to disable the strip phase in stdenv

I mentioned in the OP (sorry I know it's a long thread):

> I have set buildType = "debug"; and dontStrip = true;

Unfortunately the embedded debug stuff refers to files that transiently lived in the build context but no longer exist, which is why this workaround helps.

```console
$ dsymutil --symtab result/bin/foo | grep N_OSO
[   813] 0000faee 66 (N_OSO        ) 00     0001   0000000000000000 '/private/tmp/nix-build-foo-0.0.1.drv-10/c622dfxz35vxj0dsikh63gqq0hm3cpp1-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.1mph8jkeq6
lslull.rcgu.o'
[   829] 0000fbf4 66 (N_OSO        ) 00     0001   0000000000000000 '/private/tmp/nix-build-foo-0.0.1.drv-10/c622dfxz35vxj0dsikh63gqq0hm3cpp1-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.26mmc3qlea
vfut65.rcgu.o'
[   837] 0000fcfa 66 (N_OSO        ) 00     0001   0000000000000000 '/private/tmp/nix-build-foo-0.0.1.drv-10/c622dfxz35vxj0dsikh63gqq0hm3cpp1-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.28tzmkjoog
9e5ies.rcgu.o'
[   849] 0000fe18 66 (N_OSO        ) 00     0001   0000000000000000 '/private/tmp/nix-build-foo-0.0.1.drv-10/c622dfxz35vxj0dsikh63gqq0hm3cpp1-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.3wbd25whpq
64nxph.rcgu.o'
[   861] 0000ff43 66 (N_OSO        ) 00     0001   0000000000000000 '/private/tmp/nix-build-foo-0.0.1.drv-10/c622dfxz35vxj0dsikh63gqq0hm3cpp1-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.47dfdyzh59
z3owvd.rcgu.o'
[   882] 00010157 66 (N_OSO        ) 00     0001   0000000000000000 '/private/tmp/nix-build-foo-0.0.1.drv-10/c622dfxz35vxj0dsikh63gqq0hm3cpp1-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.5atnikm7ef
n225fx.rcgu.o'
```
