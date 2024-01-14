From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mipsel-linux-gnu.go
Date: Sun, 14 Jan 2024 13:15:18 +0000
Message-ID: <279863.c1890950092@nixpkgs.nixlore.dev>
In-Reply-To: <279863@nixpkgs.nixlore.dev>
References: <279863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279863#issuecomment-1890950092
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like go itself is adding these flags:

```
src/debug/elf/file_test.go
831-                                    Field: []dwarf.Field{
832:                                            {Attr: dwarf.AttrProducer, Val: "GNU C11 5.4.0 20160609 -meb -mips32 -mtune=mips32r2 -mfpxx -mllsc -mno-shared -mabi=32 -g -gdwarf-2", Class: dwarf.ClassString},
833-                                            {Attr: dwarf.AttrLanguage, Val: int64(12), Class: dwarf.ClassConstant},
```
