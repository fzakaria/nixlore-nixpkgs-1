From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: disable LTO
Date: Thu, 10 Jul 2025 20:29:41 +0000
Message-ID: <422814.c3058961335@nixpkgs.nixlore.dev>
In-Reply-To: <422814@nixpkgs.nixlore.dev>
References: <422814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422814#issuecomment-3058961335
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if it affects vanilla FF 128 ESR

I would have no clue... But the bug report was for floorp and indeed disabling LTO on vanilla FF ESR 128 seems a bit of a nuclear option for me. The bug seems very sneaky too, sometimes I get it and sometimes I don't... Both on my intel and nvidia systems. Only tested floorp though.

> What's the performance impact here? LTO on Firefox is not a trivial optimization, to say it lightly.

[This report by gentoo maintainers](https://wiki.gentoo.org/wiki/Project:Mozilla/Firefox_Benchmarks_2025_Q1) might be able to answer your question:

> ![image](https://wiki.gentoo.org/images/b/be/Firefox-136.0.2-benchmarks-2025-q1-gcc-vs-clang-comparison.png)

Looks like you lose around 4 percent-points against the baseline build. That's not insignificant, but to me it's not so bad compared to it crashing randomly all the time.
