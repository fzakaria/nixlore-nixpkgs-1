From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph PyO3 tracking issue
Date: Mon, 27 Oct 2025 12:25:55 +0000
Message-ID: <380823.c3451023125@nixpkgs.nixlore.dev>
In-Reply-To: <380823@nixpkgs.nixlore.dev>
References: <380823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380823#issuecomment-3451023125
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant PR that I don't see referenced here yet:

- #455889

> Is the backporting of the patch easy? I don't use _cephadm_ or _dashboard_ either. I mainly care that Ceph doesn't break for us, you, etc.

**completely untested**, just guessing here

Ideally we could just apply [ceph#62951](https://redirect.github.com/ceph/ceph/pull/62951) onto the latest *squid* release (i.e. adding it as a *fetchpatch* or such in #455889), although I think we also need [ceph#65959](https://redirect.github.com/ceph/ceph/pull/65959) for this to work properly.
The latter isn't merged yet, which means nixpkgs policy recommends against using *fetchpatch*, however if we're lucky the PR is a perfect revert of the original commit, meaning we could use the original commit and revert that one (I think *fetchpatch* can revert a patch?) as it has a stable commit id, so we'd avoid any and all vendoring in this repo, and thereby have all relevant upstream changes implicitly referenced.

The [commit log of the *squid* branch](https://github.com/ceph/ceph/commits/squid/) is really hard to read in the GitHub view since the actual message is only in the body of the merge commits, not the title, which makes it a little difficult to find out whether there were related changes lately (*git log* may be better for this)

> Do you think the "we'd have to carry the Python 3.11 related issues from [#442652](https://github.com/NixOS/nixpkgs/issues/442652) via vendored stuff for another half year which is kind of a footgun" might get us in some way? I'd hope that after/inside the 25.11 release, the Python versions don't change any more and point releases to libraries do not break the compat.

The chance it will cause issues is relatively low IMHO, but if it does, then it will likely be massive.
As we've seen with *tkinter* it's easily possible for some library to just not support older Python versions, and if something along the line happens to have a security issue it may get messy.
I'd prefer the Python 3.12 solution since we'll be able to keep 25.11 closer to *unstable* that way, even if *unstable* drops 3.11 in the next half year.

---

unviable idea (see next comment)
But what if we made the entire PyO3 mess opt-in?

In my current sleep deprived state I do see a third option; ***if*** I understand correctly then the only two modules causing PyO3 issues are *cephadm* and *dashboard*, and running just one of them doesn't cause any issues since there will only be one subinterpreter using it. So we could add flags for building the *dashboard* and *cephadm* modules, default the latter to *false* (given the Nix context I find it unlikely anyone will be using the module on the mgr), put that in the release notes, make sure that using both at the same time throws a warning (or maybe error?) referring to this issue.
This would ensure that the most likely use-case of *dashboard* users without *cephadm* would just work, users of *cephadm* could then either disable *dashboard* or configure Ceph to have two active *mgr*s (if memory serves that's possible) and run one module on each, or opt-in to a "this may break" option which explicitly recommends stopping by this issue and commenting here so we know whether there are users of both modules to begin with.

This would of course only work if:

- having just one module using cryptography via a subinterpreter works fine
- the only modules using it are *cephadm* and *dashboard*

So if anyone were to use an additional module which does use cryptography too it'd likely break, however I'm not aware of any upstream modules for which this is the case, and if a new one was added then that would hopefully be in Tentacle, meaning by then we'd have the PyO3 workaround via regular upstream releases already.

Just throwing this out there as an idea.

Basically from a user perspective:

- "I need the dashboard"
  - works out of the box
- "I need cephadm integration" (again: unlikely)
  - needs override flags (disable the dashboard, enable cephadm)
- "I need neither"
  - works out of the box
- "I need both" (also unlikely)
  - both flags need to be enabled via overrides
  - ideally print a warning or add some similar safety mechanism to make sure the
  - user is asked to report their use-case in this issue
  - user is made aware that this may cause issues due to.… well.… this
