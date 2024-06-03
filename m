From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Mon, 03 Jun 2024 09:07:24 +0000
Message-ID: <262124.c2144678847@nixpkgs.nixlore.dev>
In-Reply-To: <262124@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#issuecomment-2144678847
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: comments were unlocked.

Reposting email I’ve sent directly to participants of https://github.com/nodejs/gyp-next/pull/216 because someone (I assume accidentally) locked the ability to comment on the repository level.

cc @aduh95 @cclauss

Sorry for pinging here again, most people don’t read emails and I want to keep the discussion public.

---

Hi! Sorry for writing directly, I can’t comment on https://github.com/nodejs/gyp-next/pull/216 because someone limited the conversation on the repository 🫤

>An owner of this repository has limited the ability to comment to users that have contributed to this repository in the past.

Anyway, w.r.t.

>I hesitate because the assumption is correct for the vast majority of our Mac users and the others can use the --python option. […]

I don’t think node-gyp currently rewrites the shebang line when generating tools (see permalink below), so it’d still be using `#!/usr/bin/env python3` instead of the Python interpreter set via `--python` option.

https://github.com/nodejs/gyp-next/blob/4a8e328641dac7d6416d5061345fded81ba6fa1f/pylib/gyp/common.py#L529-L548

On that note, would it make sense to change `source[0]` to `#!{sys.executable}` instead of formatting tools command invocations with sys.executable? The only downside I can think of in this case is that POSIX shells have weird shebang handling when an executable is a text file and there is something wrong with the interpreter (see https://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html#tag_18_09_01_01) and I usually prefer to avoid shebangs if possible for this reason (though that *shouldn’t* be an issue in this case, and we already use shebangs).
That could make the change in the PR smaller and hopefully easier to maintain. What do you think?

—
Ivan
