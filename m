From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron-bin is chronically outdated
Date: Wed, 09 Apr 2025 17:03:06 +0000
Message-ID: <295770.c2790403600@nixpkgs.nixlore.dev>
In-Reply-To: <295770@nixpkgs.nixlore.dev>
References: <295770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295770#issuecomment-2790403600
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`electron_33` will become EOL on `2025-04-29` as per <https://www.electronjs.org/docs/latest/tutorial/electron-timelines>.

In the recent past, I was the one who did EOL `electron-source` version removals. I removed the source version, marked the binary version as vulnerable, opened a PR, pinged all maintainers affected by this roughly 2 weeks ahead of time and backported everything.

See #383660 for the latest example.
I feel like the structure and wording I iterated on and eventually ended up with works reasonably well.

I started doing those EOL removals because the electron maintainers eventually stopped doing them, causing the already extremely messy chromium derivation to carry even more version conditionals and requiring even more work to support EOL electron releases than necessary.

To quote Yuka in https://github.com/NixOS/nixpkgs/pull/319252#issuecomment-2165139073:

> For reference, the intention when adding source-built electron was to keep around only non-EOL versions as source-built, so once they go EOL, it should be switched over to the binary version (which should also be marked as EOL) as done in https://github.com/NixOS/nixpkgs/pull/319415

---

I intend to be no longer doing those EOL removals, given I am currently trying to get some distance from the electron subsystem in nixpkgs. At least as much distance as one could reasonably get as one of the `chromium` maintainers on which `electron-source` is based on.

In my opinion, the whole EOL removal process should be documented somewhere properly.
And whatever documentation might come out of it, should include the fact that the electron versions only have upstream support windows of roughly 6 months.
A support window of just 6 months means that _not a single_ electron version lasts a full NixOS stable release cycle.
Maybe that's even something maintainers of new electron consumers should be actively made aware of, because folks I talked to were almost always surprised by this.

Similarly, consumers in nixpkgs that use the unversioned and ever-moving `electron` top-level attribute are making major bumps painful in my experience.
https://github.com/NixOS/nixpkgs/pull/376770#pullrequestreview-2585160628 found two obvious "loud" breakages, but a bunch of silent regressions became more obvious in the time that followed after the merge.

Note that some of those regressions that went unnoticed were not due to the major version bump, but rather the fact that we decided to make `electron_35` (and by proxy `electron`) bin-only instead of source+bin back then.
However, this does imply that switching from source builds to bin for EOL versions must have caused similar issues in the past. Those just went unnoticed as well.

Also, because the question came up recently:
`electron-source` and `chromium` are heavily linked.
There are version conditionals in `chromium` of which `electron` is the only consumer and conditionals that only apply to `electron`, similar to how some conditionals only apply to `ungoogled-chromium` (e.g. extending the `patchPhase`).

Quote from <https://github.com/NixOS/nixpkgs/pull/396606#issuecomment-2783353628>:
> [...]
> `electron-source` is the only consumer of the chromium version conditionals in `chromium.mkDerivation` because electron is the only thing that is based on EOL versions of chromium stable.
> You literally get an eval warning when you remove an electron version, e.g. because it went EOL, telling you what version conditionals are no longer needed and that those can be safely removed now.
> [...]

With me no longer intending nor wanting to do the EOL removals, I would go ahead and mute those eval warning for no longer needed version conditionals by default and make them opt-in instead.
That way, the electron maintainers can remove their EOL versions without having to touch the chromium derivation, in case this makes their life easier.
I'll open a PR for muting those eval warnings by default soon and link back to this issue for completeness' sake.

_Please do not expect me to do any of the upcoming electron EOL removals._

PS: `electron_33`'s EOL date I mentioned in the beginning (`2025-04-29`) is technically in the "Restrict all breaking changes: allow only non-breaking updates and Desktop Manager changes"-phase of the upcoming `25.05` release as per #390768.
In the past this wasn't an issue, because security trumped the breaking change restriction but YMMV.

PPS: The top-level `electron` attribute is still pointing to `electron_34` instead of `electron_35`, and `electron_36` will be released the day `electron_33` becomes EOL. You (the electron maintainers) might want to decide on a policy for how to handle that, given `electron_36` will of course also become EOL within the support dates of `25.05`.
