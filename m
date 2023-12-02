From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qmk on aarch64-darwin.
Date: Sat, 02 Dec 2023 02:06:20 +0000
Message-ID: <270986.c1836993839@nixpkgs.nixlore.dev>
In-Reply-To: <270986@nixpkgs.nixlore.dev>
References: <270986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270986#issuecomment-1836993839
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` 
error: Package ‘avr-stage-final-gcc-wrapper-8.5.0’ in 
/nix/store/0wgcaahfgvf0yr5g65q99qwv6bkxr4xk-nixpkgs/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:657
is not available on the requested hostPlatform:

hostPlatform.config = "aarch64-apple-darwin"
```

> aarch64-apple-darwin ( shown in error above) I have never seen this host platform before, shouldn't this just be aarch64-darwin as well?

This is a target triple machine-vendor-operatingsystem

https://wiki.osdev.org/Target_Triplet

In this case is an ARM64 machine, made  by Apple, running Darwin kernel.


In other words, M1 has no support for avr-stage-final-gcc-wrapper-8.5.0 - a GCC "version" that generates code for AVR microcontrollers.

---------------------------

I Googled a bit and found this reddit post from three years ago:

https://www.reddit.com/r/olkb/comments/nh2fk9/guide_installing_qmk_on_m1_macbook/

In other words, it will not work.
