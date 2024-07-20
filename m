From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sat, 20 Jul 2024 13:57:30 +0000
Message-ID: <289690.c2241159634@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2241159634
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e6f90729d2a9cef030b48b58fad9180b134d2796 broke cross-compiling for Raspberry Pi:

```
jue@baxxter ~/P/nixpi-node> nix build github:NixOS/nixpkgs/e6f90729d2a9cef030b48b58fad9180b134d2796#pkgsCross.raspberryPi.texinfoInteractive
error: builder for '/nix/store/y4dk6a45ry58a02g5qxgqf6kh2l1kqm9-texinfo-interactive-armv6l-unknown-linux-gnueabihf-7.1.drv' failed with exit code 1;
       last 10 log lines:
       > checking whether the compiler supports the __inline keyword... yes
       > checking for pthread_rwlock_t... yes
       > checking whether pthread_rwlock_rdlock prefers a writer to a reader... guessing no
       > checking for nl_langinfo... yes
       > checking whether YESEXPR works... guessing yes
       > checking whether wcrtomb works in the C locale... guessing yes
       > checking whether wcrtomb return value is correct... guessing yes
       > checking whether iconv converts EUC-CN to UTF-8... configure: error: in `/build/texinfo-7.1':
       > configure: error: cannot run test program while cross compiling
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/y4dk6a45ry58a02g5qxgqf6kh2l1kqm9-texinfo-interactive-armv6l-unknown-linux-gnueabihf-7.1.drv'.
```

Is this a problem to be reported upstream? Or can we fix this ourselves?
