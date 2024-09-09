From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.CertiGraph: init at 8.19
Date: Mon, 09 Sep 2024 16:32:58 +0000
Message-ID: <340810.c2338571237@nixpkgs.nixlore.dev>
In-Reply-To: <340810@nixpkgs.nixlore.dev>
References: <340810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340810#issuecomment-2338571237
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built on coq-8.19 on "live" branch.
"CPS-Coq8.16" branch still failed to build with following error:
```
error: builder for '/nix/store/443shclw14zasrpjy4dkgh9wra49vkzy-coq8.15-Certigraph-dev.drv' failed with exit code 2;
       last 10 log lines:
       > [cannot-open-path,filesystem]
       > Warning:
       > Cannot open /nix/store/43z69yv2nv8yrjmkrbds7pjdfp29x3im-coq-8.15.2/lib/coq/user-contrib/compcert
       > [cannot-open-path,filesystem]
       > File ".//msl_ext/iter_sepcon.v", line 253, characters 54-74:
       > Error: The reference NPeano.Nat.lt_0_succ was not found in the current
       > environment.
       >
       > make: *** [Makefile:216: msl_ext/iter_sepcon.vo] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/443shclw14zasrpjy4dkgh9wra49vkzy-coq8.15-Certigraph-dev.drv'.
```
Seem that compcert is required in an older branch?
I tried to fix it by adding COMPCERT_DIR and VST_DIR makeFlags, but it still raised inconsistent assumption error.
