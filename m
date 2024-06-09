From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 04.03.07 -> 05.00.01
Date: Sun, 09 Jun 2024 12:54:35 +0000
Message-ID: <318479.c2156557131@nixpkgs.nixlore.dev>
In-Reply-To: <318479@nixpkgs.nixlore.dev>
References: <318479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318479#issuecomment-2156557131
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above error or darwin can be mitigated with:

```
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin toString [
    "-DHAVE_SETENV"
    "-DHAVE_UNSETENV"
  ];
```

Yet this surfaces another error:
```
ld: warning: ignoring file utils.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x30 0x53 0x00 0x00 )
       > Undefined symbols for architecture arm64:
       >   "_main", referenced from:
       >      implicit entry/start for main executable
       > ld: symbol(s) not found for architecture arm64
```

I tried passing in `gccStdenv` as `stdenv`, using `uildInputs = lib.optional stdenv.isDarwin stdenv.cc.cc.lib;` to ensure `libstdc++` is used, and setting the compiler with `makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];`. None of that addressed the bulid failures on darwin…
