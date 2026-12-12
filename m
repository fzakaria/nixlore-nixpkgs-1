From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] telegram-desktop: 7.4.4 -> 7.5.3
Date: Sat, 12 Dec 2026 06:40:45 +0000
Message-ID: <595331.c7646547530@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7646547530
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212064045.7LYDE2PmASMJBwie_5Gfjc71X4-rwF46WW3_K3QdQbA@z>

> I did some more debugging with gemini 4 neon and your patch now works! The trick is

Yeah, AI told me that stripping would help, too. But then you're breaking the trust chain as the recursive deps don't get verified. It's better to explicitly disable signing than hiding the broken trust chain.

The root problem is that nixpkgs provides its own libs that are signed ad-hoc and don't pass library validation. While official builds depend only on system libraries that are signed by Apple of course.
