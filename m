From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 17.0.6 -> 18.1.5 on other platforms
Date: Fri, 24 May 2024 12:41:00 +0000
Message-ID: <312617.c2129441902@nixpkgs.nixlore.dev>
In-Reply-To: <312617@nixpkgs.nixlore.dev>
References: <312617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312617#issuecomment-2129441902
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: I do run into linker errors when building `pkgsLLVM.llvmPackages_18.libcxx`; is this what you were seeing?
> 
> > x86_64-unknown-linux-gnu-ld: error: undefined symbol: __divti3

llvm18+ libcxx needs to link to libc as stated https://github.com/NixOS/nixpkgs/pull/292043 (it was git then) which is why 
https://github.com/NixOS/nixpkgs/pull/292043/commits/53730833c9fc0a6cb458eae2cf70cfb6f6a481e2#diff-52490149132ec29e0b5e70244f01f064580405a4e15bafff8c71f22e8d2779c7R57-R64

doesn't contain
```
    "-DCMAKE_EXE_LINKER_FLAGS=-nostdlib"
    "-DCMAKE_SHARED_LINKER_FLAGS=-nostdlib"
```
but it seems like it was ~dropped~ re-added when the files were unified
