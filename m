From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Sun, 27 Apr 2025 05:39:10 +0000
Message-ID: <402198.c2833176117@nixpkgs.nixlore.dev>
In-Reply-To: <402198@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#issuecomment-2833176117
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
../arch/arm64/include/asm/neon-intrinsics.h:33:10: fatal error: 'arm_neon.h' file not found
   33 | #include <arm_neon.h>
../lib/raid6/recov_neon_inner.c:7:10: fatal error: 'arm_neon.h' file not found
    7 | #include <arm_neon.h>
```
I got progress, not sure about this error. Apparently, I had forgotten a couple things which made things not actually build with LLVM but it is now and it's failing here.
