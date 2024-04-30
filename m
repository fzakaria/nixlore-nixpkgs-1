From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Tue, 30 Apr 2024 17:59:27 +0000
Message-ID: <286267.c2086298595@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#issuecomment-2086298595
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I want to start a longer discussion about pruning old OpenJDK packages overall (Including AdoptOpenJDK and OpenJDK 12/13/14/15/16), however for the sake of not letting this PR rot any longer, those will be taken to another separate PR for discussion.
> > 
> > Considering nothing within Nixpkgs itself uses any of those, and they have all long been marked insecure, broken, or both, it is unlikely that it would be an issue. However it still warrants discussion.
> > 
> > For now, AdoptOpenJDK will remain as it is.
> 
> I think definitely we need to stop adding more OpenJDK packages if we don't have enough resources to keep them up-to-date. For me maybe we can keep just OpenJDK LTS releases, and drop everything else, unless something needs it (e.g.: Jetbrains JDK since this is used for Idea).
> 
> But yes, this should be done in another discussion. I think if there is no other blocker here we should merge this PR and maybe fix the breakage once it hits `master`. WDYT @Infinidoge?

I think we should keep most of the packages, because while it is a maintenance burden, they are packages that are likely to be used. I think the 2 things we need for maintainability are update scripts and documentation.
Pruning old (version) packages is only needed now because they are particularly problematic to keep building. Though with that said, we should have a policy about when they should be pruned.

I'm generally of the mind that if we can keep something building without it being much effort, we should keep it in Nixpkgs.
