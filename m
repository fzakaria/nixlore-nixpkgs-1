From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix native stdenv build on ppc64
Date: Sun, 06 Jul 2025 15:19:16 +0000
Message-ID: <421280.rc2188390696@nixpkgs.nixlore.dev>
In-Reply-To: <421280.rc2183176477@nixpkgs.nixlore.dev>
References: <421280@nixpkgs.nixlore.dev> <421280.rc2183176477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280#discussion_r2188390696
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
> @@ -36,6 +36,11 @@ stdenv.mkDerivation {
>        ''
>          sed -i 's:gnulib-tests::g' Makefile.in
>        ''
> +    else if stdenv.hostPlatform.isPower64 then
> +      # x <= 1.0L assertion fails. Maybe an issue with long double behaviour - on POWER, IBM double-double implementation is used instead of an IEEE 754 compliant one.

The underlying issue seems to be that GCC, with `-std={c,gnu}23`, changes `LDBL_EPSILON` (on this platform/configuration) from `4.94065645841246544176568792868221e-324L` to `2.46519032881566189191165176650871e-32L`. This throws off the calculations in this test, since `LDBL_EPSILON` is now alot larger than before, and causes it to fail.

Without vs with `-std=c23` set. `long double` values are printed as pairs of 64-bit hex values.
```
In LDBL_EPSILON test                                                                            In LDBL_EPSILON test
LDBL_EPSILON: 0000000000000001 0000000000000000                                               | LDBL_EPSILON: 3960000000000000 0000000000000000
me: 3ff0000000000000 0000000000000001                                                         | me: 3ff0000000000000 3960000000000000
Looping from 0 to 212:                                                                          Looping from 0 to 212:
Iteration 0                                                                                     Iteration 0
        half_n: 0000000000000000 0000000000000000                                                       half_n: 0000000000000000 0000000000000000
        x: 00003fffb85484c0 0000000000000000                                                  |         x: 00003fffaf63a4c0 0000000000000000
        00003fffb85484c0 0000000000000000 <= 3ff0000000000000 0000000000000000 ? true         |         00003fffaf63a4c0 0000000000000000 <= 3ff0000000000000 0000000000000000 ? true
Iteration 1                                                                                     Iteration 1
        half_n: 3ff0000000000000 0000000000000000                                                       half_n: 3ff0000000000000 0000000000000000
        x: 0000000000000001 0000000000000000                                                  |         x: 3960000000000000 0000000000000000
        0000000000000001 0000000000000000 <= 3ff0000000000000 0000000000000000 ? true         |         3960000000000000 0000000000000000 <= 3ff0000000000000 0000000000000000 ? true
Iteration 2                                                                                     Iteration 2
        half_n: 3fe0000000000000 0000000000000000                                                       half_n: 3fe0000000000000 0000000000000000
        x: 3fe0000000000000 0000000000000001                                                  |         x: 3fe0000000000000 3960000000000000
        3fe0000000000000 0000000000000001 <= 3ff0000000000000 0000000000000000 ? true         |         3fe0000000000000 3960000000000000 <= 3ff0000000000000 0000000000000000 ? true

[...]

Iteration 106                                                                                   Iteration 106
        half_n: 3960000000000000 0000000000000000                                             |         half_n: 3960000000000000 0000000000000000
        x: 3ff0000000000000 b960000000000000                                                  |         x: 3ff0000000000000 0000000000000000
        3ff0000000000000 b960000000000000 <= 3ff0000000000000 0000000000000000 ? true         |         3ff0000000000000 0000000000000000 <= 3ff0000000000000 0000000000000000 ? false
```
Unsure why it looks like `(0x3ff[29 0s] <= 0x3ff[29 0s]) == false`, either I'm printing the values slightly wrong or the CPU thinks in ways I don't quite grasp. Either way, this trips the assert at `n == 106` under `std={c,gnu}23`.

This change in behaviour comes from GCC & the C23 standard, not anything that gnulib did (https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=53acc10ee81116536d4eb6fbba62a90f329b75ce). So gnulib needs to fix its C23 compliance before opting into that standard for this test to work. Will send a report to their ML.

(`-std=gnu23` gets used due to the `configure` script checking for C23 features, finding them when passing this flag, and subsequently using it from that point on. When I re-`autoconf` the project, I can't get that check to be emitted again though. And I don't know (nor do I really *want* to know) how all this `autoconf` stuff works in detail and why the resulting `configure` scripts differ. Just wanted to mention this behaviour.)
