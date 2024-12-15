From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 15 Dec 2024 17:42:13 +0000
Message-ID: <365057.c2543971632@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2543971632
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I like the design. But I wonder about backwards compatibility. Will users suddenly experience this not working as expected in their existing expressions?

(orthogonal) Ideas:
1. Support the old attributes, rewriting them as the new.
2. Put assertions in that fire if the old attributes are in use.
3. (alternatively, emit trace deprecation warnings)
4. Catch the case where users supply something invalid. (Currently they can put anything in there, which can be confusing if there is a typo and things don't work as intended).

I don't know what level of support users should expect of these (existing) attributes, but I can say that I would probably find things quite confusing when this lands, had I not seen this PR.
