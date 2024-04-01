From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Nix package produces an invalid dev include directory
Date: Mon, 01 Apr 2024 14:26:01 +0000
Message-ID: <300092.c2029842384@nixpkgs.nixlore.dev>
In-Reply-To: <300092@nixpkgs.nixlore.dev>
References: <300092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300092#issuecomment-2029842384
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind elaborating how your build system looks like?
The `.pc` files in the dev output appear to set an include path just like you do in the change above:

```
$ cat /nix/store/3l3vv298sxp14fx7qyrja98a7hv39wc8-nix-2.21.1-dev/lib/pkgconfig/nix-cmd.pc 
prefix=/nix/store/37cpz75hiy7gm0a6l4cpl2v14xpg0r4p-nix-2.21.1
libdir=/nix/store/37cpz75hiy7gm0a6l4cpl2v14xpg0r4p-nix-2.21.1/lib
includedir=/nix/store/3l3vv298sxp14fx7qyrja98a7hv39wc8-nix-2.21.1-dev/include

Name: Nix
Description: Nix Package Manager
Version: 2.21.1
Libs: -L${libdir} -lnixcmd
Cflags: -I${includedir}/nix -std=c++2a
```
