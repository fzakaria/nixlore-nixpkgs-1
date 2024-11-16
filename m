From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix build on 32 bit platforms
Date: Sat, 16 Nov 2024 11:53:54 +0000
Message-ID: <354842.c2480535545@nixpkgs.nixlore.dev>
In-Reply-To: <354842@nixpkgs.nixlore.dev>
References: <354842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354842#issuecomment-2480535545
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have gc-ed the toolchain since then so I cannot show you the exact failure but I can describe it: the test fails because the systemcall utimes fails with EINVAL. I confirmed with strace that utimensat is called with the nanosecond argument set to 100000000. The manpage documents that this argument is indeed invalid. I had a look in the source code and it is reasonably easy to understand.
This function converts the timestamp passed to utimensat from a double `time` (2**31 in the test) to `struct timespec`:

https://github.com/nodejs/node/blob/ecedcba357603a68530a0106d5bc0eb76bb89bcd/deps/uv/src/unix/fs.c#L206-L223

```
  ts.tv_sec  = time;
  ts.tv_nsec = (time - ts.tv_sec) * 1e9;
```
on 32 bit platform with 32 bit time_t, this results in an invalid computation where `tv_sec` is INT_MAX and tv_nsec contains a full second instead of a fractional part of a second.

The only solution for this test to pass, is to compile every package with `-D_TIME_BITS=64`. Source: 
https://wiki.gentoo.org/wiki/Project:Toolchain/time64_migration 
> Libraries using time_t directly or indirectly needs to be switched at the same time. Applications using any such libraries must be switched at the same time too.

Additionally, doing this might not be a good idea on i386 because it is likely that the most frequent usage of i386 libraries is to make old, binary only software work on x86_64 and compiling with `-D_TIME_BITS=64` breaks ABI. See https://lwn.net/Articles/938149/

As a result my impression is that:
- this change is admittedly a bandaid which hides that node will break in 2038
- the good solution is to change stdenv to compile with `-D_TIME_BITS=64` . This has deep consequences, and deserves discussion about i386.
I would like to not block on such a better solution.
