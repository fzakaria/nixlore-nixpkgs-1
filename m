From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: cancel concurrent runs
Date: Sun, 08 Jun 2025 13:57:00 +0000
Message-ID: <414800.c2954093365@nixpkgs.nixlore.dev>
In-Reply-To: <414800@nixpkgs.nixlore.dev>
References: <414800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414800#issuecomment-2954093365
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I may be wrong, but I believe cancelled jobs still (kinda) count as a failure, at least enough to trigger an email notification?

Yes. I already brought this up in #412608, so those cancelled jobs are happening more frequently already. The only solution is to set up an email filter for them, because https://github.com/orgs/community/discussions/13015 is far from being solved.

> There may also be the potential for race conditions here; as it's the _already running_ job that gets cancelled. E.g. maybe the job could get cancelled after pushing the backport branch but before creating the PR? Or at least, after doing some backporting work but before finishing. Not sure if these are practical or theoretical issues though.

I thought about this case, too. For #412608, I looked quite a bit into how cancellation of jobs works and there is a grace period before forced shutdown. So I'm hoping that once the backport action is ready to push stuff, the push + creation of the PR will actually be rather fast - thus they might still finish in time. Of course.. that depends on how this action deals with cancellation requests. **If** this becomes a problem, we might look into https://github.com/NixOS/nixpkgs/pull/412659#discussion_r2117830811, aka rolling our own backport action, which could do better in this regard.

So, for now, I'm willing to try and see.

> Maybe there's a way to use a non-cancelling concurrency group, but have the subsequent jobs "skip" if the backport has already happened?

That would be an alternative, if the backport action would support it silently. It does not, right now. When you already had a backport for 25.05, for example, and then add a backport for 24.11 later, the action will try to create both again and fail loudly for 25.05. If this would happen in an idempotent way, then that would be much better, yes.
