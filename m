From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Wed, 16 Oct 2024 13:44:49 +0000
Message-ID: <328247.c2416887627@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2416887627
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the failure, ignore my last night's comments.
I think we're seeing https://github.com/llvm/llvm-project/issues/100791:

```
...
       For full logs, run 'nix log /nix/store/nj1p8kbps8hg4mh9dck0lakbsi9anb0n-triton-llvm-19.1.0-rc1.drv'.                    
┏━ 1 Errors: 
┃ error: builder for '/nix/store/nj1p8kbps8hg4mh9dck0lakbsi9anb0n-triton-llvm-19.1.0-rc1.drv' failed with exit code 1;
...
❯ nix-diff ./result /nix/store/nj1p8kbps8hg4mh9dck0lakbsi9anb0n-triton-llvm-19.1.0-rc1.drv --color=always
...
5422   │           • The set of input derivation names do not match:
5423   │               - binutils-patchelfed-ld-wrapper-2.42
5424   │               - glibc-2.39-52
5425   │               + binutils-patchelfed-ld-wrapper-2.43.1
5426   │               + glibc-2.40-36
...
```
