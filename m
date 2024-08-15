From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Thu, 15 Aug 2024 00:49:42 +0000
Message-ID: <334638.c2290171482@nixpkgs.nixlore.dev>
In-Reply-To: <334638@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2290171482
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> None of the issues described by soatok are practically exploitable. We definitely should not disable libolm support, as having no encryption is _way_ worse than having "vulnerabilities" that cannot be exploited.

Just to clarify: this PR is about giving a warning to nixpkgs libolm users that issues have been raised and might impact their threat model. It is not about disabling encryption for the users of said software but warning them and giving them a choice.

At a Linux distribution level, it is hard to judge what might be the usage of a specific software for a potential user (to put it another way, it is hard to evaluate the threat model of a specific user). In the nixpkgs/NixOS case we do not have a lot of other choices to alert users :/ .

The impacted packages are leaf packages so people allowing them should not burn too much CPU time rebuilding them if this PR gets merged.

In any cases `libolm` was marked as deprecated by upstream so downstream consumers will have to move to an alternative I suppose?
