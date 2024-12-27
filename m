From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full crashes due to illegal instruction on x86_64 CPU without avx
Date: Fri, 27 Dec 2024 01:15:55 +0000
Message-ID: <368440.c2563211597@nixpkgs.nixlore.dev>
In-Reply-To: <368440@nixpkgs.nixlore.dev>
References: <368440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368440#issuecomment-2563211597
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The instruction causing the SIGILL is `vpxor` (AVX2), executed within `liblcevc_dec_api.so`:
```console
$ gdb --args nix run github:nixos/nixpkgs/de1864217bfa9b5845f465e771e0ecb48b30e02d#ffmpeg-full -- -version
Thread 1 "ffmpeg" received signal SIGILL, Illegal instruction.                                                                             
0x00007ffff2ededdd in lcevc_dec::decoder::DecoderPool::DecoderPool(unsigned long) () from /nix/store/9ng1mirk4xsmc293ck41fgbbs93ssn8g-lcevcdec-3.2.1-lib/lib/liblcevc_dec_api.so                                                                                                       
(gdb) disass                                                                                                           
Dump of assembler code for function _ZN9lcevc_dec7decoder11DecoderPoolC2Em:
[…]
=> 0x00007ffff2ededdd <+669>:   vpxor  %xmm0,%xmm0,%xmm0
```
