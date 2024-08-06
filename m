From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Tue, 06 Aug 2024 10:25:44 +0000
Message-ID: <330685.c2270936333@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2270936333
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that the patches in https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2259307241 fix the issue!

I took a closer look at the kernel versions that are packaged in NixOS 24.05 and tested them with my hardware.  Here's what I observed:

Kernel      | contains breaking patch ([discovered here](https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2258846253))         | contains fixing patches ([discovered here](https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2259307241))                                                                                                                                      | patched kernel   | unpatched kernel
------------|:---------------------------------------------------------------------------------------------------------------------------:|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------:|:----------------:|:-----------------------------:
`v6.10.3`   | [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=97ab304ecd95c0b1703ff8c8c3956dc6e2afe8e1) | [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=e0e7bc2cbee93778c4ad7d9a792d425ffb5af6f7), [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=0298f51652be47b79780833e0b63194e1231fa34) | (does not apply) | OK
`v6.9.12`   | [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=ccae5c6a1fab9494c86b7856faf05e296c617702) |  no                                                                                                                                                                                                                                                      | OK               | BUGGY
`v6.8.12`   |  no                                                                                                                         |  no                                                                                                                                                                                                                                                      | (does not apply) | OK
`v6.6.44`   | [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=ab5a6208b4d6872b1c6ecea1867940fc668cc76d) |  no                                                                                                                                                                                                                                                      | OK               | BUGGY
`v6.1.103`  | [yes](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=b188d7f3dfab10e332e3c1066e18857964a520d2) |  no                                                                                                                                                                                                                                                      | OK               | BUGGY
`v5.15.164` |  no                                                                                                                         |  no                                                                                                                                                                                                                                                      | (does not apply) | BUGGY
`v5.10.223` |  no                                                                                                                         |  no                                                                                                                                                                                                                                                      | (does not apply) | (does not boot on my machine)
`v5.4.281`  |  no                                                                                                                         |  no                                                                                                                                                                                                                                                      | (does not apply) | (does not boot on my machine)

I guess the next step would be to propose the fixing patches for inclusion in affected LTS kernels.  According to https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html , patches that fix "serious issues as reported by a user of a distribution" should only be submitted by a distribution kernel maintainer.

Dear NixOS kernel maintainer team @TredwellGit , @Ma27 , @NeQuissimus , @alyssais , how do you assess this situation?  Can you help in upstreaming those patches into LTS kernels?

Thanks in advance for your support!
