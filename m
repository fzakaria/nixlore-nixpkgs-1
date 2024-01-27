From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: 0.4.1 -> 0.5.0
Date: Sat, 27 Jan 2024 23:07:03 +0000
Message-ID: <284139.c1913361820@nixpkgs.nixlore.dev>
In-Reply-To: <284139@nixpkgs.nixlore.dev>
References: <284139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284139#issuecomment-1913361820
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't work under Darwin, however:
>
> ```shell
> $ presenterm
> dyld[2724]: Library not loaded: /private/tmp/nix-build-presenterm-0.5.0.drv-0/source/target/aarch64-apple-darwin/release/build/sixel-sys-aa2caf6664e765f9/out/lib/libsixel.1.dylib
>   Referenced from: <245B66B2-85C9-3419-8D05-8FFAAF5AAFEE> /nix/store/6d3ddchgj49icap33hg0gl692yy310wy-presenterm-0.5.0/bin/presenterm
>   Reason: tried: '/private/tmp/nix-build-presenterm-0.5.0.drv-0/source/target/aarch64-apple-darwin/release/build/sixel-sys-aa2caf6664e765f9/out/lib/libsixel.1.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/private/tmp/nix-build-presenterm-0.5.0.drv-0/source/target/aarch64-apple-darwin/release/build/sixel-sys-aa2caf6664e765f9/out/lib/libsixel.1.dylib' (no such file), '/private/tmp/nix-build-presenterm-0.5.0.drv-0/source/target/aarch64-apple-darwin/release/build/sixel-sys-aa2caf6664e765f9/out/lib/libsixel.1.dylib' (no such file), '/usr/local/lib/libsixel.1.dylib' (no such file), '/usr/lib/libsixel.1.dylib' (no such file, not in dyld cache)
> Abort trap: 6
> ```
>
> Probably need a combination of `otool` and `install_name_tool` to fix this.

This is weird. I have added a test that runs `presenter --help` after the `installPhase`.
It works fine on `darwin`... Is it happening for you when simply running `presenterm --help` ?
