From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Wed, 01 May 2024 16:40:35 +0000
Message-ID: <308138.c2088743004@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2088743004
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain why we want multiple versions?

Several enterprise appliances (TrueNAS and PFSense come to mind) are based off of relatively shallow forks of FreeBSD. TrueNAS in particular is known for lagging a version behind the latest FreeBSD offering, so I wanted to not leave those users in the dust. The application for configuring a FreeBSD appliance with nix is, of course, being able to build app jails (not a feature we have right now but I've been slowly building up to it).

And, of course, I would like to be able to work on the bleeding edge for other purposes. My vision was that the only things we would 100% make sure worked would be `freebsd14` and `freebsd13` (pending the release of 15 of course), and `freebsd` would be the latest of these two.

I'm noticing suddenly the `patchesRoot` variable is missing. I'm not sure whether that was an explicit rejection or just considered to not be part of this PR - it is in fact essential for being able to support multiple versions, since different versions will need different sets of patches. I've just added it.

I was thinking a little bit about the feasibility of being able to override the entire splice with your own source information and `patchesRoot` so that you could theoretically work off of a fork if you're willing to play debugger for a while, and then hiding both `freebsdGit` and `freebsdBranches` from the consumer of nixpkgs. That might better signal our support goal, though I am genuinely clueless about how it might interact with John's beautiful splices.

Adjacent to this goal is the goal of moving the freebsd ports tree. I think if compatibility for freebsd-ports is at all present in nixpkgs, it should live outside the freebsd package set due to the difficulties in switching its version in tandem with the freebsd-base version.
