From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Tue, 01 Jul 2025 11:50:30 +0000
Message-ID: <421313.c3023636743@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#issuecomment-3023636743
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please split the change to fetchhg into its own PR.

To be clear, the other changes to `ruamel-yaml` depend on this change, *and* rebuilding `ruamel-yaml` itself is enough to cause >5000 rebuilds. Given this info, do you still want it split? AFAIK there is no policy that would require this, and while I could see changes to a fetcher normally warranting a PR split, the change to `fetchhg` here is *so*  trivial and unlikely to cause any issues I really can't see a need for it. Also, this is targeting staging so if there *is* an issue there's plenty of time for me to respond w/o reverting. (TL; DR: other changes in this PR depend on it, typically changes to things outside of the main topic of the PR are allowed if they are in scope, AFAIK there isn't a policy that means that norm doesn't apply here, and the change is trivial and targets staging).

Oh, and splitting the PR has two additional side effects: it would require me to draft this PR until that one is merged, and then would require me to rebase on staging rather than my usual merge-base of master and staging (I use this to avoid the risk of the base branch being changed and causing a mass-ping). 

I was unaware `lib.extendMkDerivation` existed, that is the obvious choice and I'll update this PR to use it.
