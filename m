From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: use DWARF exception handling for i686-w64-mingw32
Date: Sat, 19 Apr 2025 17:20:10 +0000
Message-ID: <367564.c2816790340@nixpkgs.nixlore.dev>
In-Reply-To: <367564@nixpkgs.nixlore.dev>
References: <367564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367564#issuecomment-2816790340
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add more context to this PR, mingw gcc has 3 exception handling methods:

1. SJLJ: works on both x64/x32, slow, not supported by rust
2. DWARF2: works only on x32, faster but bloats file size a bit
3. SEH: works only on x64, fast, interoperable with msvc

(source: https://wiki.qt.io/MinGW-64-bit#Exception_handling:_SJLJ,_DWARF,_and_SEH)

Before #89582, both x64 and x32 used SJLJ which is the worst option.
That PR made x64 use SEH (which is normally the default) by deleting the `--enable-sjlj-exception` flag.

This PR makes x32 use DWARF2 EH, by disabling SJLJ. I think `--with-dwarf2` is not strictly necessary, but that's what MSYS2 and ArchLinux do.

You can find the source for how GCC picks the EH method here: https://github.com/gcc-mirror/gcc/blob/releases/gcc-14.2.0/gcc/common/config/i386/i386-common.cc#L2072-L2089
`DWARF2_UNWIND_INFO` on x32 is defined here: https://github.com/gcc-mirror/gcc/blob/releases/gcc-14.2.0/gcc/config/i386/cygming.h#L355-L366
As a side note, x64 enables dwarf2 here https://github.com/gcc-mirror/gcc/blob/releases/gcc-14.2.0/gcc/config/i386/x86-64.h#L78-L82

@Ericson2314 As the person who merged #89582, can you look into this?
