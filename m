From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Sat, 01 Mar 2025 15:42:31 +0000
Message-ID: <350097.c2692288991@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2692288991
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However, this is about a NixOS module, not the `openssh` package distributed in `nixpkgs`
> 
> I don't think that makes any difference here. The expectation in NixOS is that you use the package through the module and they are usually seen as a union used in tandem.
>
> > so it makes sense to ask whether it's expected behaviour _from a configuration management system._ And indeed, many (if not most) configuration management systems will remove `authorized_keys` entries they do not manage. (by default)
>
> They remove the keys from the files they manage. [...]

I am well aware of the current behaviour and implementation, but you completely missed the point:

NixOS is, in many ways, a declarative configuration management system (which uses the nixpkgs software distribution) and so many users have expectations more in-line with how other configuration management systems work, rather than what is default behaviour in other distros.  As previously stated:

> > From that point of view, it is surprising for users that SSH's authorized keys are the union of declaratively and mutably managed entries

---

> but that is the upstream documented and battle tested way of doing things.

I have no idea what you mean here, since upstream doesn't say anything about configuration management, handling of declaratively- vs. mutably-managed `authorized_keys` entries, etc.

---

> [...] because NixOS had a broken pam module in the past which is probably only used by a few hundred or thousand people at most.

This is **at least the fourth time** I need to repeat, this isn't specifically about #31611.  That particular issue was only a singular instance of a wider class of security issues, where `authorized_keys` is trusted to authorize actions which would otherwise not be possible.

For instance, if a user has an `authorized_keys` entry declared with `command="internal-sftp"` (or whichever other SFTP server) to provide only remote file transfer, it's trivial to add a new entry in `~/.ssh/authorized_keys` which isn't limited to file transfter.
This is a common way to provide file transfer only, without the ability to start a shell and run arbitrarish code.

---

> > and that panned out for the few users I was able to ask.
> 
> IMO I would have the exact opposite. [...] I imagine that they would be very surprised why NixOS turns that default off

I'm not interested in your imagination, only in actual data.  As previously stated, we could poll the user base if this is a contention point, but one would need to take care not to introduce bias (in the polled sample, in the framing of the question(s), etc.)

---

> Long post, this PR got reverted before.

Due to a bug that CI missed, and which I had fixed before even opening this PR.

> The justification that the PAM module allows privilege escalation through this is not enough and the issue is clearly in the PAM module.

Again, this isn't about #31611.  I'm aware that specific issue is resolved, since I was the one to fix it.

> Also if I can write into the authoirzed_keys file then I can also write into .profile and drop a reverse shell for your there.

It's quite common for non-shell users to be used with SSH, for instance to allow file-transfer, git access, etc.

> This PR has been in limbo for 3 months and I am going to close it now.

And I am reopening it now.  This feels particularly aggravating given that this isn't the first time that you take multiple months to reply, on this very topic, but apparently the rest of us are held to higher standards of timeliness.

For your information, in the 3 months since the last reply, people were otherwise occupied by the winter holidays and other early-year celebrations.  Furthermore, I have been severely ill since, so I have been less able to engage with nixpkgs development.

This is not a sign that the PR was abandoned, and in the future you ought to ask whether it is the case, rather than unilateraly closing.

> Maybe the hardening profile has a place for this setting because if we are going to change it, then this is going to be the place for it.

I suspect it might be *more* surprising for users if the hardening profiled differed from NixOS' default in that regard, as it (mostly) avoids this kind of functional change. @emilazy or @joachifm would likely have a better idea.

---

As final note, this [isn't the first time] I requested you dial down your assertiveness: other people than yourself have technical opinions worth listening to, and may have context or information you are missing.

This is even more problematic when your statements are full of untruths.  While I previously ascribed those to over-hasty replies and not having read the previous conversation, the more you make the same factual errors **which I already corrected**, the harder it is for me to assume those aren't deliberate lies.

As you seem to ignore all comments not aligned with your prior opinions on this topic, including those correcting factual mistakes, and do not seem willing to respect others' boundaries (or respect others enough to read their messages at all) I am left with no choice but request that @NixOS/moderation handle this situation.

I will however point out that this is consistent with the behaviours which previously saw the removal of your commit privileges; in particular, you have been known to [deliberately and unashamedly] breach others' communicated boundaries, force your opinions on others through PR reviews (about syntax, among other things) etc.

To @NixOS/moderation: I am not particularly reachable via email while ill, but I am reachable on various IM platforms.  I'll email you my Signal details shortly. (I'm still not on Matrix, for various reasons, though I plan to set up a home server & account, this year)

[deliberately and unashamedly]: https://logs.nix.samueldr.com/nixos-dev/2021-04-04#4817600
[isn't the first time]: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2423334460
