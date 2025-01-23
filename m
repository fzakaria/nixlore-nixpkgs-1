From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: use llvm 14 for cuda
Date: Thu, 23 Jan 2025 16:41:47 +0000
Message-ID: <333562.c2610373612@nixpkgs.nixlore.dev>
In-Reply-To: <333562@nixpkgs.nixlore.dev>
References: <333562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333562#issuecomment-2610373612
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is https://github.com/catboost/catboost/issues/2540 still a problem? I tried bumping CUDA to 12 but ran into errors like this:
```
catboost>   /nix/store/ccm40rk4zlaarhqncxrfmav3yxkrf89h-glibc-2.40-36-dev/include/bits/string_fortified.h(107):
catboost>   error: linkage specification is incompatible with previous "stpncpy"
catboost>   (declared at line 499 of
catboost>   /nix/store/ccm40rk4zlaarhqncxrfmav3yxkrf89h-glibc-2.40-36-dev/include/string.h)
catboost>
catboost>
catboost>      stpncpy (char * const __attribute__ ((__pass_object_size__ (2 > 1))) __dest, const char *__src, size_t __n) noexcept (true)
catboost>      ^
```
