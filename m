From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fetch-nupkg SkiaSharp.NativeAssets.Linux 3.0.0-preview.4.1
Date: Sun, 05 Jan 2025 03:53:06 +0000
Message-ID: <370827.c2571490787@nixpkgs.nixlore.dev>
In-Reply-To: <370827@nixpkgs.nixlore.dev>
References: <370827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370827#issuecomment-2571490787
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't this just break at runtime?

Doesn't seem to in my testing.
 
> Why is this thing even using musl libc? Shouldn't there be variant for glibc?

Probably because the current override for SkiaSharp removes the `linux-x64` runtime directory that *could* have the glibc version, however I'm not sure.

Update:
It seems like there's multiple `libSkiaSharp.so` files [in the package](https://nuget.info/packages/SkiaSharp.NativeAssets.Linux/3.0.0-preview.4.1), the ones outside of `runtimes/` are all linked to musl libc, the others seem to be linked to normal gcc.
