From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Sun, 12 May 2024 20:47:11 +0000
Message-ID: <311069.c2106370260@nixpkgs.nixlore.dev>
In-Reply-To: <311069@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#issuecomment-2106370260
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > callers won't normally see the version-mismatch messages because they are only part of the tester's build log,
> 
> Users of the package won't, but maintainers and contributors to the package will, and they won't easily understand what's going on.
> [...]
> Interesting. I agree that we should first fix the error behavior, but I don't think we should trade it for a release that causes warning fatigue. Maybe remove the message altogether when the version check is disabled? Then we can merge that and add a helpful message without hurry.

I find it odd to talk about “warning fatigue” in that context, since it's usually meant for warnings emitted in nix evaluation.

Regardless, I feel the issue is somewhat overstated, since the message is only ever visible when explicitely looking **at the build log of `foo.tests.pkg-config`.**  It's not visible when evaluating the drv, or looking at the drv's build log.

In any case, we could easily just not emit the warning at all unless `versionCheck` if that's a blocker
