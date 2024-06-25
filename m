From: "codyps" <codyps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lighthouse:_4.6.0_=E2=86=92_5.2.0?=
Date: Tue, 25 Jun 2024 14:42:33 +0000
Message-ID: <322106.c2189154339@nixpkgs.nixlore.dev>
In-Reply-To: <322106@nixpkgs.nixlore.dev>
References: <322106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322106#issuecomment-2189154339
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build fails on ofborg:
> 
> ```
> For more information about this error, try `rustc --explain E0658`.
> Couldn't compile the test.
> failures:
>     common/lighthouse_metrics/src/lib.rs - (line 22)
> ```

I've pushed a fix in this:

> Added the patch `fix-dep-lazy_static.patch` because otherwise building the tests attempts to use the internal (sysroot) version of lazy_static, which is not allowed by rustc.
