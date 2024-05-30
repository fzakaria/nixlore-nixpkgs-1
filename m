From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Thu, 30 May 2024 08:21:03 +0000
Message-ID: <315337.c2138982188@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138982188
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think #310373 is important to bring up in this conversation.

at first glance, `finalAttrs` does seem like a "silver bullet" to overrides propagating across the expression. however, continuing from the example above:

```nix
lib.trace (withRec.overrideAttrs { version = "0.2.0"; }).src.rev # v0.1.0
lib.trace (withFinalAttrs.overrideAttrs { version = "0.2.0"; }).src.rev # v0.2.0
```

while the `rev` of `src` *is* overridden through `finalAttrs`, `hash` isn't. as explained in the issue, this and other uses of `finalAttrs` can easily introduce a lot of footguns to users when overriding; and even in the best case, the use of `finalAttrs` over `rec` here doesn't really improve anything for the end user

> At the very least I'd like reviewers to stop nitpicking between these.

this is probably what i want most out of this issue, though. a lot of times the differences between these patterns are exactly that: nitpicks. i'm sure it's frustrated many here time and time again - and if it doesn't actually benefit our user in many cases, why are we doing it? why are we giving new contributors a hard time over preferred patterns to reach the same goal?

i would personally encourage package maintainers to use their personal preference unless it's actually affecting how the expression is used or defined. for other readability/consistency concerns, we will hopefully have `nixfmt` soon tree-wide soon 😄
