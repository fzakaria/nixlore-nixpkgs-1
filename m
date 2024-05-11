From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: build for the right architecture
Date: Sat, 11 May 2024 11:29:43 +0000
Message-ID: <310783.c2105684845@nixpkgs.nixlore.dev>
In-Reply-To: <310783@nixpkgs.nixlore.dev>
References: <310783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310783#issuecomment-2105684845
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

verified against xcompile for Nvidia jetson AGX.

before the patch, notice the path claims to be aarch64 but the ELF is x86-64:
```
file xksdsjdkp0x2rf77fwg2sh2b5blbsxmy-rutabaga_gfx-aarch64-unknown-linux-gnu-0.1.2/lib/librutabaga_gfx_ffi.so.0.1.2
xksdsjdkp0x2rf77fwg2sh2b5blbsxmy-rutabaga_gfx-aarch64-unknown-linux-gnu-0.1.2/lib/librutabaga_gfx_ffi.so.0.1.2: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
```

after the patch :
```
file 45giciy1pjcj1f8q3za56w5qphdmrm5y-rutabaga_gfx-aarch64-unknown-linux-gnu-0.1.2/lib/librutabaga_gfx_ffi.so.0.1.2
45giciy1pjcj1f8q3za56w5qphdmrm5y-rutabaga_gfx-aarch64-unknown-linux-gnu-0.1.2/lib/librutabaga_gfx_ffi.so.0.1.2: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, not stripped
```
