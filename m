From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Wed, 06 Nov 2024 09:43:05 +0000
Message-ID: <353709.c2459143624@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2459143624
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect is done:
```
0e4c64ff9cef5800c6a3f4838c66a918ceb61398 is the first bad commit
commit 0e4c64ff9cef5800c6a3f4838c66a918ceb61398
Author: K900 <me@0upti.me>
Date:   Thu Oct 17 17:12:25 2024 +0300

    linux_6_6: 6.6.56 -> 6.6.57

 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
So, yes, this is a kernel bug
