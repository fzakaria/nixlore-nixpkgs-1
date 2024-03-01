From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: stop running strip-preserve-atime.test
Date: Fri, 01 Mar 2024 04:46:33 +0000
Message-ID: <292379.c1972501066@nixpkgs.nixlore.dev>
In-Reply-To: <292379@nixpkgs.nixlore.dev>
References: <292379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292379#issuecomment-1972501066
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This might be a leap year's day bug, or it might be something else](https://gist.github.com/GrahamcOfBorg/06332e8d2617ebc7d7a4f286370a1d6c).

```
error: builder for '/nix/store/jcjpdpx1xicl4hrssxvds3lc8asr4n4f-tzdata-2024a.drv' failed with exit code 2;
       last 10 log lines:
       > now=`./date +%s` && \
       >      future=`expr 28 '*' 366 '*' 24 '*' 60 '*' 60 + $now` && \
       >      ./zdump -i -t $now,$future \
       >              $(find $PWD/check_now.dir/????*/ -type f) \
       >            >check_now.dir/zdump.tab
       > awk \
       >     -v zdump_table=check_now.dir/zdump.tab \
       >       -f checknow.awk zonenow.tab
       > zones Asia/Almaty and Asia/Tashkent identical from now on
       > make: *** [Makefile:944: check_now] Error 1
       For full logs, run 'nix log /nix/store/jcjpdpx1xicl4hrssxvds3lc8asr4n4f-tzdata-2024a.drv'.
```
