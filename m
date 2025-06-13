From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: edk2: overrideAttrs not working
Date: Fri, 13 Jun 2025 14:20:35 +0000
Message-ID: <416414.c2970563386@nixpkgs.nixlore.dev>
In-Reply-To: <416414@nixpkgs.nixlore.dev>
References: <416414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416414#issuecomment-2970563386
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @mjoerg !

I tried your suggestion, it looks like it is using the right source now, but the build fails with:

```
       > Active Platform          = /build/edk2-202411-unvendored-src/OvmfPkg/OvmfPkgX64.dsc
       > .
       >
       > build.py...
       > /build/edk2-202411-unvendored-src/CryptoPkg/Library/OpensslLib/OpensslLibCrypto.inf(575): error 000E: File/directory not found in workspace
       >         /build/edk2-202411-unvendored-src/CryptoPkg/Library/OpensslLib/openssl/providers/implementations/rands/crngt.c
```

Not sure why it is failing, it doesn't look like there have been relevant changes to OVMF since the edk2 bump.

My full testing code is here: https://github.com/katexochen/nixpkgs/tree/edk2/finalattrs-mkderivation
