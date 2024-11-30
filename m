From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: 202206021410 -> 202312181441
Date: Sat, 30 Nov 2024 18:18:28 +0000
Message-ID: <286421.r2471033748@nixpkgs.nixlore.dev>
In-Reply-To: <286421@nixpkgs.nixlore.dev>
References: <286421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286421#pullrequestreview-2471033748
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does not compile with GCC 14. You need to add `-Wno-error=incompatible-pointer-types` or update to a newer fixed version.
```
/build/source/platforms/unix/vm/sqUnixVMProfile.c: In function 'initProfileThread':
/build/source/platforms/unix/vm/sqUnixVMProfile.c:163:45: error: assignment to 'void (*)(int,  siginfo_t *, void *)' from incompatible pointer type 'void (*)(int,  siginfo_t *, ucontext_t *)' [-Wincompatible-pointer-types]
  163 |         sigprof_handler_action.sa_sigaction = pcbufferSIGPROFhandler;
      |                                             ^
/build/source/src/spur64.cog.newspeak/gcc3x-cointerp.c:33523:36: warning: passing argument 1 of 'methodReturnString' discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
33523 |                 methodReturnString(attributeString);
      |
```
