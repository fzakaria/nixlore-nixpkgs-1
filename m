From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix compiling with clang
Date: Mon, 29 Jul 2024 09:08:23 +0000
Message-ID: <330252.r2204331718@nixpkgs.nixlore.dev>
In-Reply-To: <330252@nixpkgs.nixlore.dev>
References: <330252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330252#pullrequestreview-2204331718
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm getting a bunch of

```
x265> x86_64-unknown-linux-gnu-ld: error: undefined reference due to --no-allow-shlib-undefined: x265_pixel_sad_64x32_avx512                                                                        
x265> >>> referenced by libx265.so.199                                                                                                                                                              
```

and

```
x265> x86_64-unknown-linux-gnu-ld: error: undefined symbol: x265_scanPosLast_x64                                                                                                                    
x265> >>> referenced by asm-primitives.cpp                                                        
x265> >>>               asm-primitives.cpp.o:(x265::setupAssemblyPrimitives(x265::EncoderPrimitives&, int)) in archive ../libx265.a                                                                 
```

errors in the end. Please verify this actually builds.
