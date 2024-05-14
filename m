From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishu
Date: Tue, 14 May 2024 21:35:14 +0000
Message-ID: <311368.c2111178524@nixpkgs.nixlore.dev>
In-Reply-To: <311368@nixpkgs.nixlore.dev>
References: <311368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311368#issuecomment-2111178524
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, I tried to package the most recent version but I'm completely slumped by this mysterious SIGTRAP deep inside the code itself.
```
                #0  0x00007d6c09fb1f3d n/a (libframe.so + 0x81b1f3d)
                #1  0x00007d6c08eba6db n/a (libframe.so + 0x70ba6db)
                #2  0x00007d6c0e8d7975 n/a (libframe.so + 0xcad7975)
                #3  0x00007d6c0e992992 n/a (libframe.so + 0xcb92992)
                #4  0x00007d6c07d7dd85 n/a (libframe.so + 0x5f7dd85)
                #5  0x00007d6c0acd5bff n/a (libframe.so + 0x8ed5bff)
                #6  0x00007d6c07a30c4e n/a (libframe.so + 0x5c30c4e)
                #7  0x00007d6c07a227a3 n/a (libframe.so + 0x5c227a3)
                #8  0x00007d6c07f197e3 n/a (libframe.so + 0x61197e3)
                #9  0x00007d6c0e80aa31 n/a (libframe.so + 0xca0aa31)
                #10 0x00007d6c08eac86c n/a (libframe.so + 0x70ac86c)
                #11 0x00007d6c08ec1faf LarkMain (libframe.so + 0x70c1faf)
                #12 0x000056cc7f3920b4 n/a (.feishu-wrapped + 0x270b4)
                #13 0x00007d6c1394110e __libc_start_call_main (libc.so.6 + 0x2a10e)
                #14 0x00007d6c139411c9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a1c9)
                #15 0x000056cc7f38a32a _start (.feishu-wrapped + 0x1f32a)
```
`libframe.so` is a vendored dependency and it's completely devoid of any debug symbols, which makes this very annoying to debug. The fact that getting GDB to work with two layers of wrappers is also very annoying and I'm feeling like I need some outside help.

@BillHuang2001 Any insights?
