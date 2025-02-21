From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.genAttrs: make argument's order curry-friendly
Date: Fri, 21 Feb 2025 04:08:46 +0000
Message-ID: <383812.c2673357957@nixpkgs.nixlore.dev>
In-Reply-To: <383812@nixpkgs.nixlore.dev>
References: <383812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383812#issuecomment-2673357957
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that in many cases, the current form is quite a bit nicer, since it allows the function body to follow in a way that is syntactically pleasing.

```
lib.genAttrs foo (bar: {
  foobar = "foo-${bar}";
})
```

But that's not the most important thing. IMO this change only creates *more* confusion. If this PR were merged and I hadn't seen it, I would be very confused seeing code using the newly allowed form. Not to mention, this sort of loose typing is generally considered undesirable. I do not think the convention of having the function as the first argument is as important as these other considerations.
