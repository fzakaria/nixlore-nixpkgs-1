From: "solardiz" <solardiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: john: Missing AVX2 support
Date: Sat, 20 Jul 2024 14:15:27 +0000
Message-ID: <328226.c2241164794@nixpkgs.nixlore.dev>
In-Reply-To: <328226@nixpkgs.nixlore.dev>
References: <328226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328226#issuecomment-2241164794
X-GitHub-Login: solardiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there anything in the package that invokes the `john` binary other than `john` itself for the fallback mechanism?

We have some built-in programs that are part of `john` and are accessed via symlinks to it - e.g., `unshadow`. Those use the fallback mechanism, too: https://github.com/openwall/john/blob/367d6438e6bd5cfd20f3290aac479ab4f1e5fea2/src/john.c#L2040

It's not that SIMD matters much for their performance (they do not perform password hashing), but rather that they use shared object files in `john` and thus could end up running occasional compiler-generated SIMD instructions beyond the current CPU's capabilities if we did not use the fallbacks for them.

Normally, you would not need to handle these specially - they would just invoke a `john-*` fallback binary while passing their original `argv` to it (including `argv[0]`), so it'd look equivalent to being invoked via a symlink to the fallback binary. But please test.

> be careful so that 1) all john binaries look in the correct place for things like dictionaries, and 2) any other programs or scripts that invoke john should know where to look for it.

I don't see why you'd be running into such problems. Normally, it's just one package that has multiple `john-*` binaries and one start-of-chain `john` binary. All of them know the same "correct place for things like dictionaries", just because they were built with the same settings (other than `--enable-simd` differences), and "other programs or scripts that invoke john" simply invoke the start-of-chain `john` (or other symlinks such as `unshadow`), which then performs the necessary fallbacks. But of course you need to test and make sure things work.

> link to a log of a failed build - that was a while ago though: https://github.com/NixOS/nixpkgs/commit/e7ce27f9ce47bd87f8580f27583f98d29be9e4bf

Oh, right. I see we did have this bug in 1.8.0-jumbo-1 released in December 2014. We fixed it in git in December 2015. This build log you reference is from 2017, but it's reasonable you were still building our latest release of the time. Not everyone ran into this bug because it'd only be reached when libpcap development package was installed, which was/is an optional dependency - but it's reasonable that in a package you try and include the complete functionality.
