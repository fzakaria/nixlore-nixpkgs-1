From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nixos/doc:_Add_chapter_=E2=80=9Cnecessary_syste?= =?utf-8?q?m_state=E2=80=9D?=
Date: Tue, 12 Dec 2023 18:05:29 +0000
Message-ID: <273384.c1852554060@nixpkgs.nixlore.dev>
In-Reply-To: <273384@nixpkgs.nixlore.dev>
References: <273384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384#issuecomment-1852554060
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for the suggestion, that sounds quite interesting, though maybe as something to look towards in the future:
>
> Indeed this is not an objection to these docs. [...] It's a collaborative project. This could grow over time.

Oh, I think we are on the same page there: I was just trying to convey why I think it makes sense to push it off to “later,” and what kind of difficulties I expect.

IDK what's the normal process for that kind of treewide changes, prior to opening an RFC PR, but we could use some distinct place to have those conversations in.

> > * we'd need to figure out some testing strategy;
>
> We could use something like Impermanence in the tests, and add a test case that reboots and then check that e.g. the service starts and held some data.

The other way around might be easier, in terms of per-module effort: instrument the existing tests, check that the module's services etc. do not write outside their declared state location (or known-volatile locations like `/tmp`, `/run`, etc.)

> > * as-is, it doesn't quite solve the same problem: producing a machine-readable state of paths that are expected to persist, vs. a human-readable explanation of what persistent paths NixOS needs _and why_.
>
> That could be added to the new `state.<name>.*` options. [...]
> Perhaps, if implemented, this [documentation] could be generated from an empty NixOS config, with a few paragraphs of introduction.

It might still be pretty difficult to get the machine output to be *as nice* as human prose (say, here I grouped paths together within a given “module,” in a way that can't be done programatically given a flat list like `state.foo.locations = [ "/etc/passwd" "/etc/groups" "/etc/shadow"  ... ];`
... but it might well be worth the trade-off, to accept less-nice prose in exchange for stronger guarantees that the documentation is correct and up-to-date.
