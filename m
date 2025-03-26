From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: use older tbb version on macOS
Date: Wed, 26 Mar 2025 20:02:57 +0000
Message-ID: <393048.c2755625035@nixpkgs.nixlore.dev>
In-Reply-To: <393048@nixpkgs.nixlore.dev>
References: <393048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393048#issuecomment-2755625035
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It is very reproducible when switching nixpkgs in the nix flake. It breaks the test suite:
> > 
> > 
> > Thanks for the additional info. I will try to reproduce this locally.
> > Can you confirm that if you only create the override for `tbb_2022_0` like I described that it does work?
> 
> Do you mean on top of your open pull request ([NixOS/nix#12676](https://github.com/NixOS/nix/pull/12676))? if I applied to my unstable-nixpkgs branch, it has no effect. I also tried your pull request with the same result.

Oops, you are right. I forgot to add the override to the `libblake3` override.

I made that change and now you can test with `tbb_2022_0` without switching to `unstable` using this branch: https://github.com/silvanshade/nix/tree/blake3-tbb_2022_0

Once I do that, I get segfaults like you reported. So it a problem with the `tbb_2022_0` not related to the nixpkgs channel.

I investigated further and went back and compiled the examples from the BLAKE3 repo with this configuration:

```bash
cmake --fresh -S c -B c/build -DBLAKE3_USE_TBB=1 -DBLAKE3_EXAMPLES=1 -DCMAKE_INSTALL_PREFIX=c/build/install -DCMAKE_EXPORT_COMPILE_COMMANDS=1 -DCMAKE_VERBOSE_MAKEFILE=1
```

I found that if I had my environment set up to use `tbb_2022_0` installed from nix, I would get a segfault just with `c/example.c`, which doesn't even use the `tbb` update like `c/example_tbb.c`.

If I installed `tbb` instead through homebrew (which uses `2022`), no segfaults with either `c/example.c` or `c/example_tbb.c`.

That indicates there is something wrong with the nixpkgs `tbb_2022_0`.

It may have something to do with the custom patches being applied but I haven't had a chance to test further.

I don't know how easy it will be to figure out what is wrong there so I'm fine with seeing this merged until a proper solution can be found.

But I think it might be better to switch to `tbb_2021_11` for all platforms just to minimize any other potential issues.
