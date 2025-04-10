From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron-bin is chronically outdated
Date: Thu, 10 Apr 2025 17:44:23 +0000
Message-ID: <295770.c2794673572@nixpkgs.nixlore.dev>
In-Reply-To: <295770@nixpkgs.nixlore.dev>
References: <295770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295770#issuecomment-2794673572
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Similarly, consumers in nixpkgs that use the unversioned and ever-moving `electron` top-level attribute are making major bumps painful in my experience. [#376770 (review)](https://github.com/NixOS/nixpkgs/pull/376770#pullrequestreview-2585160628) found two obvious "loud" breakages, but a bunch of silent regressions became more obvious in the time that followed after the merge.
> 
> Could you link an example of a silent regression that happened? I would like to learn the usual causes.

Examples of silent regressions for `electron_34`:

- #382497
	- #379886
	- #380991
	- #380617
- #383706
	- #380429
- #385588 (maybe because #374996 wasn't backported yet?)

I think the ABI breakages recently were unrelated to any bump in particular, which is why they aren't part of that list, but they are another mode of failures one may or may not have thought of previously.

There are also electron apps that hardcode a list of flags e.g. for GPU acceleration. Those flags have a tendency to change with chromium versions from time to time.
But GPU acceleration is a hit or miss anyway so YMMV /shrug.

And then there are breaking changes in electron itself, of course: https://www.electronjs.org/docs/latest/breaking-changes

I am honestly a bit surprised we don't see as much fallout when bumping the unversioned `electron` attribute to another major version.

`electron_34` just has been especially messy and parts of it could have been avoided.

The point I am trying was make is:

You cannot be sure there are no regressions when you suddenly bump the electron major version of almost 100 packages at the same time without being familiar with every single package in question. I'd argue you'd have to test and validate every single aspect of each package at runtime because of the sheer complexity of this ecosystem.
To me this sounds like a perfect match for something the maintainers of those packages should do on their own and at their own pace. Which is why I told folks to please avoid using the unversioned attribute in the past.

> > Note that some of those regressions that went unnoticed were not due to the major version bump, but rather the fact that we decided to make `electron_35` (and by proxy `electron`) bin-only instead of source+bin back then. However, this does imply that switching from source builds to bin for EOL versions must have caused similar issues in the past. Those just went unnoticed as well.
> 
> BTW, for those wondering, this type of error should no longer happen since [#386808](https://github.com/NixOS/nixpkgs/pull/386808) was merged.

This was another regression caused by switching from source+bin to bin-only on Linux, similar to #383706, yes.

#382497 on the other hand could have happened with source builds just as well. It just happened to be the case that `electron_34` (based on `chromium` M132) was added a bit late and someone already contributed a fix for `chromium` M131+ in December.

I don't think one can confidently hit the merge button on one of those `electron` major bumps and say "This will not cause any breakage whatsoever."
At least I certainly didn't.

> I'll try getting rid of the electron_33 (and electron_32) usages.

Thanks :)
