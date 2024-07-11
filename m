From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xeus-cling broken
Date: Thu, 11 Jul 2024 03:37:46 +0000
Message-ID: <306782.c2221954104@nixpkgs.nixlore.dev>
In-Reply-To: <306782@nixpkgs.nixlore.dev>
References: <306782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306782#issuecomment-2221954104
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vgvassilev, is there any chance you could tell us why this is happening?

The problem arose after we upgraded `cling` and `xeus-cling` from LLVM 9 to LLVM 13. My understanding is that this issue happens when some package has LLVM components compiled into it statically, and then also tries to dynamically link against libLLVM.so, resulting in an error about double-registering command line options.

I saw that [xeus-cpp](https://github.com/compiler-research/xeus-cpp) runs against later LLVM versions, so presumably solved this problem somehow.

(I was also wondering, should I be thinking about switching my efforts from the old `cling` + `xeus-cling` to `CppInterop` + `xeus-cpp`? The latter is better supported and is the approach of the future, right?)

Thanks in advance for any help!
