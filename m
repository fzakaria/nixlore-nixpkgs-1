From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umask from `/etc/login.defs` is not applied
Date: Sun, 04 Jan 2026 20:00:45 +0000
Message-ID: <346922.c3708381174@nixpkgs.nixlore.dev>
In-Reply-To: <346922@nixpkgs.nixlore.dev>
References: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-3708381174
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, we can clean up the mess and avoid breaking anything by doing this:

That sounds like a good plan to me.

> Then, we can have a separate discussion about changing the UMASK default to 077. But since that won't be blocking any bug fixes, I doubt it will be a priority.

That's true (but personally I'd still like to see the default eventually changed to `0077`).

> [EDIT] I guess if someone manually enabled pam_umask and wants 077, then step (3) would be a breaking change for them. Or if someone configured UMASK expecting it to apply to new home directories, but did not configure HOME_MODE, then step (2) would be a breaking change. I think these are small enough edge cases, but we should make a breaking changes announcement.

If both changes (`pam_umask` module + your proposed list here) are merged at once, then I think these "breaking changes" don't come up at all. Do you think it's feasible to bundle them together? I'm happy to update my current PR.
