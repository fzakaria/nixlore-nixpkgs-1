From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Wed, 04 Dec 2024 19:02:59 +0000
Message-ID: <350097.c2518325572@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2518325572
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a huge gotcha that I don't feel comfortable sneaking in right before release for `stateVersion=="24.11"`. I was honestly shocked to see the previous attempt be self-merged. [...] I'm not convinced this has received enough visibility/consensus

@pbsds This doesn't seem to me like a fair characterisation of the situation, given that:
- This change first appeared in #279894 at the request of openssh's maintainer, over 11 months ago. (January 9th)
- Due to not receiving any further feedback/approvals (despite repeated requests) even as the 24.05 release drew near, I split it off into #309025.
- I only started receiving feedback back in June, which I addressed and answered to the best of my capacities, and then in September (after I rebased the branch and worked around #325674), giving at least one month after the last round of feedback before even considering to merge.

The only exception to that was a last-minute comment from Sandro which, quite bluntly, brought up points which had already been answered (as he repeatedly did in that PR, without ever addressing any of the answers he received) or were outright falsehoods; **even then**, I provided time for him to reply prior to the merge.

In what way is >10 months of seeking reviews and integrating developer feedback, “sneaking in” ?  Where do we put the bar for “enough visibility” ?

> as such I'd prefer for the people running bleeding unstable to first have a chance to get a feel for it.

That is fair, though I'm unsure many people set `stateVersion = lib.versions.majorMinor lib.version`, especially on systems with stateful services, which are the least-unlikely to be affected in unexpected ways.

Anyhow, we have a chance to do exactly that this release cycle... assuming reviews come soon-enough to get this merged well-ahead of the release.

---

> We also have to check cloud-init as it relies on being able to set ssh keys.

I'm not a `cloud-init` user, so I don't know anything about its integration in NixOS, but at the very least `nixosTests.cloud-init` does exercise the ability to set SSH keys, and succeeds in this branch.

---

> Might be relevant for nixos-anywhere, it's using ssh-copy-id.

Right, I don't know whether `nixos-anywhere` reports eval-time warnings with `--build-on-remote`.
If it does (as well as in the default case with a local build) the module's warning should trigger if there aren't users with authorized keys in the configuration.
