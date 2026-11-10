From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Tue, 10 Nov 2026 00:05:21 +0000
Message-ID: <351516.c6754903237@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-6754903237
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ana-rchy sorry to be hard on this, but this is the issue tracker. Gamescope *should* work (though e.g. steam's new recording feature breaks it, which is a steam bug, and has nothing to do with nixpkgs). If you have issues go to the NixOS discourse or matrix rooms. Trying to support people in the issue tracker results in dozens of threads with unrelated discussion that we can't do anything about in nixpkgs, and makes the issues impossible to use for tracking actual problems that can be fixed.

You can report problems for triage, but if you must, create a separate ticket for that one. I do think it'll be something like having to do the `LD_PRELOAD` dance because steam is silly, though.

> The code you shared is from nixos-25.05 and has since been removed in [#524488](https://github.com/NixOS/nixpkgs/pull/524488) because bubblewrap doesn't support `setuid` anymore.

Yep, you're right, good spot.

I sat down and dug into this further; it *does* seem sensible to me that a setcap binary wouldn't gain those capabilities inside a cgroup, because that'd be an easy way to escalate privileges. A glance through the [bubblwrap issue tracker confirms this](https://github.com/containers/bubblewrap/issues/460#issuecomment-948890678).

So I think using capsysnice within the steam fhswrapper is inherently impossible (and the fatal error comes from the security wrapper trying to raise ambient capabilities when it cannot do so). As further evidence, looking through the gamescope extension for the steam flatpak, various issues in that repo also have the `CAP_SYS_NICE`-missing warning.

So I'm fairly certain that using `capSysNice = true` with steam inside bubblewrap is just inherently impossible. *This* means that, to finally and ultimately resolve this issue, we just need to make steam not use the `security.wrappers` version of gamescope.

The warning about performance impact is then just something we have to live with, perhaps even patch out. There's nothing that can be done about that (and, in fact, with steam moving to being distributed as a container itself, maybe the warning should be changed upstream).

---

The only real question left is how to best achieve making steam execute the non-security-wrapper gamescope. Looking at `buildFHSEnv`, [`PATH` is set to prioritize `/run/wrappers/bin`](https://github.com/NixOS/nixpkgs/blob/a959508eba056d64f7ce2232e8e94db3e7796291/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix#L105), which AIUI will make it so those binaries can never work within any fhsenv. We could hack it and override the `PATH` order for steam specifically so that we can get a version of gamescope that hasn't been given the wrapper treatment, but this seems like a systemic issue.

@K900 last touched this, and @Atemu before them; Back then, nixpkgs had two implementations of the fhsenv stuff, one with and one without bubblewrap, and the former probably *could* execute setcap binaries correctly. I'm guessing that this entry to `PATH` is vestigial and should be removed.

@K900 / @Atemu, can either of you confirm whether that inclusion of `/run/wrappers` makes any sense at all? Should it be removed from `buildFHSEnvBubblewrap`?
