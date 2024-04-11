From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.tcl
Date: Thu, 11 Apr 2024 02:10:58 +0000
Message-ID: <303259.c2048807002@nixpkgs.nixlore.dev>
In-Reply-To: <303259@nixpkgs.nixlore.dev>
References: <303259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303259#issuecomment-2048807002
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding

```
      postConfigure = ''
        sed -ie '/^COMPAT_OBJS/s/strtoul.o//' Makefile
      '';
```

fixed the the duplicate symbol error, but now i'm getting this:

`/nix/store/37phs74i2zf4vx500nvvp1zfjvqc3i6g-x86_64-unknown-linux-musl-binutils-2.41/bin/x86_64-unknown-linux-musl-ld: /nix/store/crpqrn5cmgkl8zkxh2gfdxv5k75p87q2-x86_64-unknown-linux-musl-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-musl/13.2.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol '__TMC_END__' can not be used when making a shared object`

which might be beyond my capabilities
