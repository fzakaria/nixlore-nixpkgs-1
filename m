From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix mingw build problem
Date: Tue, 11 Feb 2025 05:32:38 +0000
Message-ID: <379996.c2649834594@nixpkgs.nixlore.dev>
In-Reply-To: <379996@nixpkgs.nixlore.dev>
References: <379996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379996#issuecomment-2649834594
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would an unconditional glob be possible now?

I don't see how. With the MinGW builds, you end up with `libunwind.a` and `libunwind.dll.a` in the `lib` directory and you specifically want to link the `libunwind.dll.a` to `libunwind_shared.dll.a`. Meanwhile on Linux you have `libunwind.a` and `libunwind.so` and you want to link `libunwind.so` to `libunwind_shared.so`. I don't see how you will readily glob those together into a single, unconditional link. But I also don't know what constants might be available to put in there.

We can't just use the shared library extension, because the Windows file we want to link isn't a shared library. It's a static stub library that loads and references the shared library. Neither can we use the static extension, because we aren't really wanting to link the static form of the file. And we can't go with just a `libunwind.*`, because there are at least 4 of those in the native build (`libunwind.a`, `libunwind.so`, `libunwind.so.1`, and `libunwind.so.1.0`).

So unless there is a constant somewhere for "link target extension for shared library" that resolves to `.dll.a` for MinGW targets and `.so` for Unix targets, I don't see a way to make this unconditional.
