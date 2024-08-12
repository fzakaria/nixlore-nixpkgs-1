From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Mon, 12 Aug 2024 10:00:34 +0000
Message-ID: <330685.c2283555809@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2283555809
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I retested with new kernels by applying https://github.com/NixOS/nixpkgs/pull/333945 .  Sadly, nothing has changed -- at least on my hardware:

Kernel      | contains breaking patch ([discovered here](https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2258846253))         | contains fixing patches ([discovered here](https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2259307241))                                                                                                                                      | patched kernel   | unpatched kernel
------------|:---------------------------------------------------------------------------------------------------------------------------:|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------:|:----------------:|:-----------------------------:
`v6.10.4`   | [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=97ab304ecd95c0b1703ff8c8c3956dc6e2afe8e1) | [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=e0e7bc2cbee93778c4ad7d9a792d425ffb5af6f7), [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=0298f51652be47b79780833e0b63194e1231fa34) | (does not apply) | OK
`v6.6.45`   | [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=ab5a6208b4d6872b1c6ecea1867940fc668cc76d) |  no                                                                                                                                                                                                                                                      | OK               | BUGGY
`v6.1.104`  | [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=b188d7f3dfab10e332e3c1066e18857964a520d2) |  no                                                                                                                                                                                                                                                      | OK               | BUGGY

Luckily, the [workaround by @yajo](https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2279718903) seems to work quite well (tested with unpatched `v6.1.104`, albeit superficially).

Dear @alyssais , the [lkml posting](https://lore.kernel.org/lkml/14e54a89-5c62-41b2-8205-d69ddf75e7c7@linux.intel.com/) you found looks promising.  However, I can't find any information whether that effort is ongoing and finally ending up in a stable release.  Is there anything else we can do in the meantime?
